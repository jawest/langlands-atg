# PGU₄ at ramified places: oriented principal-series matching, the exact collision locus, and a barrier

*Continuation of [the joint Pfaffian note](even-projective-unitary-joint-pfaffian.md), §§4–5, and of [the multiplicity theorem](even-projective-unitary-multiplicity.md). Sections 1, 2, 4 and 6 are local and unconditional. Section 3 is global and uses exactly the inputs of the multiplicity theorem; no PGU, GU or similitude correspondence is assumed, and the target compatibility is not an input. Exact checks: [check_pgu4_ramified_orientation.py](check_pgu4_ramified_orientation.py) (standard library, `python3 -I`, 468 checks).*

## 0. Outcome

The all-finite-place oriented gap is **closed on the tempered principal-series locus away from an explicitly classified collision set**, and **provably not closable at collision places by the present inputs**.

1. **Theorem A (local oriented dictionary).** For a constituent of a representation induced from the Borel or Siegel parabolic, the outer element \(t_x=\mathrm{diag}(x,x,1,1)\) acts by the central character of the inducing datum times a transport operator determined by the \(U(2,2)\)-restriction alone. That central character value is minus a joint Pfaffian of the Levi parameter. For the principal series there is a closed formula for every joint test.
2. **Theorem B (global, positive).** At every finite place where the arithmetic section is bounded, toral on \(W_{E_w}\) and has zero monodromy, the actual local component is the generic constituent of a unitary principal series. Its canonical principal-series parameter (Solleveld), equal to its Fargues–Scholze parameter, is the arithmetic section **with its orientation**, unless the place is a collision place.
3. **Theorem C (exact collision locus).** For a two-orientation local parameter the following are equivalent: the exterior-square companion cannot separate the orientations; *no* algebraic companion of the L-group, with or without \(\mathrm{GL}_k\) twists, can separate them; the two orientations are conjugate element by element; the orientation flip is a quadratic twist or an outer twist (Xu's residual ambiguity). On the toral locus collisions are cut out by an explicit condition and are always quadratic twists.
4. **Theorem D (barrier).** At a collision place the two candidate local components have the same \(U^0\)-restriction, the same \(\mathrm{SO}_6\) and \(\mathrm{GSpin}_6\) parameters (isomorphic restrictions in the quadratic-twist case), the same parameter-side γ-factors for every twisted companion, and they lie in twists of one Xu packet. Changing the local component only at \(v\) leaves all of these data unchanged but destroys automorphy. So none of these data can decide the sign.
5. **Stress tests (§6).** The dyadic example is a collision of both types, with \(\kappa=\delta_{\mathbf Q_2(\sqrt3)}\) or \(\delta_{\mathbf Q_2(i)}\). This gives an explicit counterexample to the strongest natural intermediate claim, that the \(U_4\) and \(\mathrm{SO}_6\) restrictions determine the local component. Irreducible parameters with nonzero monodromy never collide.
6. **Missing theorem (§7).** What remains is one scalar identity per collision place: an excursion-level (joint-invariant) local–global compatibility. On the principal series it is the single sign identity \(\lambda_v(t_{x_s})=b_1b_2(\rho_v)\).

## 1. The local central quotient and restriction rules

Let \(k\) be a nonarchimedean local field of characteristic zero, \(e/k\) a quadratic field extension with involution \(c\), \(\delta=\delta_{e/k}\), and \(N=N_{e/k}\). Let \(V=e^4\) with the hyperbolic Hermitian form \(\langle e_i,e_{5-j}\rangle=\delta_{ij}\) (antidiagonal matrix \(\Phi\)). Put \(\mathrm{GU}=\{g:g^*\Phi g=\nu(g)\Phi\}\), \(Z=R_{e/k}\mathbf G_m\), \(H=\mathrm{GU}/Z=\mathrm{PGU}(2,2)\), \(U=U(V)\), and let \(U^0\) be the image of \(U(k)\) in \(H(k)\). Hilbert 90 gives \(H(k)=\mathrm{GU}(k)/e^\times\).

The L-group is \({}^LH=\mathrm{SL}_4\rtimes W_k\), with \(W_k\) acting through \(\mathrm{Gal}(e/k)\) by \(\theta(g)=Jg^{-t}J^{-1}\). Here \(J\) is the skew antidiagonal matrix with \(J_{14}=-J_{23}=J_{32}=-J_{41}=1\), as in [the orientation note](even-projective-unitary-orientation.md). Fix \(s\in W_k\setminus W_e\). For an outer element write \(\phi(x)=(B_x,x)\) and \(M_x=B_xJ\). Let \(a\) be the \(Z(\mathrm{SL}_4)\)-valued cocycle with \(a|_{W_e}=1\) and \(a(w)=i\) for \(w\notin W_e\). Its class has order two (\(a^2=\delta\) is the coboundary of \(iI\)). The two **orientations** of a parameter are \(\phi\) and \(\phi\otimes a\), and they are the only \(\mathrm{SL}_4\)-classes in its \(\mathrm{GL}_4\rtimes W_k\)-class ([orientation note, §2](even-projective-unitary-orientation.md#2-the-arithmetic-orientations-really-differ-at-finite-places)). Let \(W:{}^LH\to O_6\) be \((g,w)\mapsto\Lambda^2(g)T^{\epsilon(w)}\) with \(T=(\Lambda^2J)C\) and \(\epsilon(w)=0\) or \(1\) as \(w\in W_e\) or not. The check verifies \(T^2=1\), \(\det T=-1\) and \(\operatorname{tr}T=4\), so \(T\) is already the determinant \(-1\) reflection of the [weak theorem's convention](even-projective-unitary-pgu4.md#2-two-actual-automorphic-pullbacks). Then \(W\) is a homomorphism onto \(O_6\) with kernel \(\{\pm I\}\).

**Lemma 1.1 (quotients and characters).**

1. \(\nu\) induces \(H(k)/U^0\simeq k^\times/Ne^\times\simeq\mathbf Z/2\), split by \(x\mapsto t_x=[\mathrm{diag}(x,x,1,1)]\), which has multiplier \(x\).
2. The map \([\mathrm{diag}(t_1,t_2,\nu c(t_2)^{-1},\nu c(t_1)^{-1})]\mapsto(t_1/t_2,\ \nu/N t_2)\) is an isomorphism \(T_H(k)\simeq e^\times\times k^\times\). Here \(T^0:=T_H(k)\cap U^0\) is the image of \(T_U(k)\) and has index two.
3. For every parabolic \(P\supset B\), \(H(k)=U^0T_H(k)=U^0P(k)\). Let \(f:\mathrm{SO}(V_6)\to\mathrm{PSO}(V_6)\simeq H\) be the quasi-split \(D_3\) identification of [the weak theorem](even-projective-unitary-pgu4.md#2-two-actual-automorphic-pullbacks). Then \(f(\mathrm{SO}(V_6)(k))\) is normal with abelian quotient, and \(H(k)=f(\mathrm{SO}(V_6)(k))\,T_H(k)\).
4. The character \(\chi_a\) of \(H(k)\) attached to \(a\) by Langlands duality ([Borel, *Automorphic L-functions*, Corvallis, Proc. Sympos. Pure Math. 33.2, §10.2](https://www.ams.org/books/pspum/033.2/)) is \(\delta\circ\nu\). Let \(\kappa:W_k\to\{\pm1\}\), viewed in \(H^1(W_k,Z(\mathrm{SL}_4))\). Its character \(\chi_\kappa\) is trivial on \(f(\mathrm{SO}(V_6)(k))\) and on the image of \(\mathrm{GSpin}_6^\delta(k)\). Its restriction to \(U^0\) is trivial exactly when \(\kappa|_{W_e}=1\). The restriction of \(\chi_a\) to \(f(\mathrm{SO}(V_6)(k))\) is \(\delta\circ\mathrm{sn}\).

*Proof.* (1) This is the local case of [the orientation note, §3](even-projective-unitary-orientation.md#3-exactly-two-adelic-components-on-the-hyperbolic-locus). If \(\nu(g)=Nz\) then \(gz^{-1}\in U(k)\). Also \((t_x)^*\Phi t_x=x\Phi\) (checked).

(2) The kernel of the displayed map is the centre \((z,z,Nz)\), and \((u,y)\) is hit by \((t_1,t_2,\nu)=(u,1,y)\).

(3) The element \(t_x\) lies in \(T_H\subset P\). By Borel–Tits, \(H(k)=T_H(k)H(k)^+\), where \(H(k)^+\) is generated by unipotent radicals. Central maps are isomorphisms on unipotent radicals, so \(H(k)^+\subset f(\mathrm{SO}(V_6)(k))\).

(4) By (3), a character of \(H(k)\) is determined by its restriction to \(T_H(k)\). Restriction to a torus corresponds to pushing the cocycle into \(H^1(W_k,\widehat T)\) (naturality of the torus correspondence, [Borel, Corvallis §10.2](https://www.ams.org/books/pspum/033.2/)). Under §2 below, the rational cocharacter \(x\mapsto t_x\) is dual to \(\xi_{12}=e_1^*+e_2^*\) on \(\widehat T\). This gives \(\chi_a(t_x)=\xi_{12}(a(\mathrm{Art}_k x))\), which is \(\xi_{12}(iI)=-1\) for \(x\notin Ne^\times\) and \(1\) otherwise. So \(\chi_a(t_x)=\delta(x)\). Moreover \(a\) dies in \(H^1(W_k,Z(\widehat U))\): there \(c\) inverts \(\mathbf C^\times\), and \(i=z/c(z)=z^2\) for \(z^2=i\). Hence \(\chi_a|_{T^0}=1\).

For \(\kappa\), the dual of \(f\) is \(\Lambda^2\), which squares the centre \(\mu_4\to\mu_2\). It therefore kills \(\kappa\) (values \(\pm1\)) and sends \(a\) to \(\delta\in H^1(W_k,\mu_2)\), whose \(\mathrm{SO}(V_6)\)-character is \(\delta\circ\mathrm{sn}\). The dual of \(\mathrm{GSpin}_6^\delta\to H\) is \(\Lambda^2\) into the scalars of \(\mathrm{GSO}_6\), with the same effect. The image of \(\kappa\) in \(H^1(W_k,Z(\widehat U))\) is trivial iff \(\kappa|_{W_e}\) is trivial, because coboundaries are trivial on \(W_e\). \(\square\)

Concretely \(\chi_\kappa=\kappa\circ\mathrm{sim}_O\), with \(\mathrm{sim}_O\) the similitude factor of \(\mathrm{GSO}(V_6)\) modulo squares. For example \(\mathrm{sim}_O(t_x)=x^2\), so \(\chi_\kappa(t_x)=1=\xi_{12}(\pm I)\). This description is not used below.

**Lemma 1.2 (Clifford rules).** Let \(\pi\in\mathrm{Irr}\,H(k)\).

1. \(\Theta_{\pi\otimes\chi_a}=\Theta_\pi\) on \(U^0\) and \(=-\Theta_\pi\) on \(H(k)\setminus U^0\). So the orientation of \(\pi\) relative to \(\pi|_{U^0}\) is carried by the character on the outer coset.
2. \(\pi|_{U^0}\) is irreducible iff \(\pi\not\simeq\pi\otimes\chi_a\). In that case \(\sigma=\pi|_{U^0}\) is \(H(k)\)-stable and \(\operatorname{Ind}_{U^0}^{H}\sigma=\pi\oplus\pi\otimes\chi_a\).
3. \(H\) is adjoint, so it has a single Whittaker class. Both \(\pi\) and \(\pi\otimes\chi_a\) are generic for it, so genericity never fixes an orientation. \(U\) has two Whittaker classes, exchanged by \(t_x\), and in case (2) \(\sigma\) is generic for both.

*Proof.* (1) and (2) are index-two Clifford theory, using \(\chi_a|_{U^0}=1\). For (3), \(\chi_a\) is trivial on unipotent elements. \(\square\)

**Lemma 1.3 (restriction and induction).** Let \(P=MN\supset B\), \(P^0=P\cap U^0\), \(M^0=M\cap U^0\), and \(\tau\in\mathrm{Irr}\,M(k)\).

1. Restriction of functions is a \(U^0\)-isomorphism \(\operatorname{Ind}_P^H\tau\to\operatorname{Ind}_{P^0}^{U^0}(\tau|_{M^0})\) (normalized induction; \(\delta_{P^0}=\delta_P|_{P^0}\)).
2. Restriction to \(f(\mathrm{SO}(V_6)(k))\) gives \(\operatorname{Ind}_{f^{-1}P}^{\mathrm{SO}(V_6)}(f^*\tau)\).
3. For a character \(\lambda_U\) of \(T^0\), \(\operatorname{Ind}_{U^0}^H\operatorname{Ind}_{B^0}^{U^0}\lambda_U\simeq\operatorname{Ind}_B^H\lambda\oplus\operatorname{Ind}_B^H(\lambda\chi_a)\) for either extension \(\lambda\) of \(\lambda_U\).

*Proof.* Parts (1) and (2) are Mackey's formula with the single double coset of Lemma 1.1(3). For (3) use transitivity, together with \(\operatorname{Ind}_{B^0}^{B}\lambda_U=\lambda\oplus\lambda\chi_a\), since \(B/B^0=T_H/T^0\simeq\mathbf Z/2\). \(\square\)

## 2. Theorem A: the oriented dictionary

Let \(\mathrm{Art}_k\) be the reciprocity map of the torus correspondence and put \(x_s=\mathrm{Art}_k^{-1}(s)\in k^\times\setminus Ne^\times\). Let \(P_1\) be the Siegel parabolic, the stabilizer of \(\langle e_1,e_2\rangle\). Its Levi \(M_1\) is the quotient of \(R_{e/k}\mathrm{GL}_2\times\mathbf G_m\) by \(Z\), with \(\widehat M_1=S(\mathrm{GL}_2\times\mathrm{GL}_2)\) and with \(\theta\) exchanging the blocks. Give \(M_1\) the correspondence induced from \(\mathrm{GL}_2(e)\times k^\times\) restricted to representations trivial on \(Z\). This is canonical, and it satisfies Borel's central-character property.

**Theorem A.** Let \(P\in\{B,P_1\}\) with Levi \(M\). Let \(\tau\in\mathrm{Irr}\,M(k)\) with parameter \(\phi_\tau\), and let \(\pi\) be any constituent of \(\operatorname{Ind}_P^H\tau\).

1. **Representation side.** The element \(t_x\) is central in \(M\). For \(f\) in the induced space and \(u\in U^0\),
   \[
   (\pi(t_x)f)(u)=\omega_\tau(t_x)\,\delta_P^{1/2}(t_x)\,f(t_x^{-1}ut_x).
   \]
   The transport \(T_xf(u)=f(t_x^{-1}ut_x)\) depends only on the \(U^0\)-model \(\operatorname{Ind}_{P^0}^{U^0}(\tau|_{M^0})\), which \(\tau\) and \(\tau\otimes\chi_a\) share. Thus, at any nonnorm \(x\), the orientation of \(\pi\) relative to its \(U^0\)-restriction is the sign \(\omega_\tau(t_x)\). This is the normalized-intertwiner form of the sign.
2. **Parameter side.** Write \(\phi_\tau(s)=(\mathrm{diag}(B_1,B_2),s)\), with \(2\times2\) blocks; for \(P=B\), \(B_1=\mathrm{diag}(b_1,b_2)\). Then
   \[
   \omega_\tau(t_{x_s})=\det B_1 .
   \]
   Suppose the \(W_e\)-constituents of the two blocks are disjoint. Then the block projector \(A_1\) lies in \(\mathcal A=\operatorname{span}\phi_\tau(W_e)\), and \(\mathrm{Pf}_{\phi_\tau}(s;A_1)=-\omega_\tau(t_{x_s})\).
3. **Full toral formula.** Let \(P=B\), \(\tau=\lambda\), and \(\phi_\lambda|_{W_e}=\mu_1\oplus\mu_2\oplus\mu_3\oplus\mu_4\) in antidiagonal order (\(\mu_{5-i}=(\mu_i\circ\mathrm{Ad}\,s)^{-1}\)). Every \(A\in\mathcal A\) acts by scalars \(a_i\) on the lines, and
   \[
   \mathrm{Pf}_{\phi_\lambda}(s;A)=-\bigl(a_1+a_4\mu_1(s^2)^{-1}\bigr)\bigl(a_2+a_3\mu_2(s^2)^{-1}\bigr)\,\lambda(t_{x_s}).
   \]
4. **Compatibilities.** Replacing \(\tau\) by \(\tau\otimes\chi_a\) and \(\phi_\tau\) by \(\phi_\tau\otimes a\) changes the sign of both sides of (1)–(3). It changes neither the \(U^0\)-restriction nor the \(\mathrm{GL}_4\)-image of the parameter. On the orthogonal side, \(f^*(\pi\otimes\chi_a)=f^*\pi\otimes\delta\circ\mathrm{sn}\), and the parameter becomes \(W\circ\phi\otimes\delta\). For tempered \(\tau\) and \(P=B\), the constituents of \(\pi|_{U^0}\) have Mok parameter the \(\mathrm{GL}_4\)-image of \(\phi_\lambda\). The constituents of \(f^*\pi\) have Arthur parameter \(W\circ\phi_\lambda\) as an \(O_6\)-class.

*Proof.* (1) The element \(t_x=\mathrm{diag}(xI_2,I_2)\) commutes with \(\mathrm{diag}(A,\nu A^{*-1})\). By Lemma 1.3(1), \(f(ut_x)=f(t_x\cdot t_x^{-1}ut_x)=(\tau\delta_P^{1/2})(t_x)f(t_x^{-1}ut_x)\), and \(\tau(t_x)=\omega_\tau(t_x)\). Conjugation by \(t_x\) fixes \(M^0\) pointwise and preserves \(N\), so \(T_x\) preserves the induced space.

(2) The map \(\xi:x\mapsto t_x\) is a \(k\)-rational central cocharacter of \(M\). It lifts to \((1,1,0,0;1)\) in \(X_*(T_{\mathrm{GU}})\), with \(c(a;b)=(b-a_4,b-a_3,b-a_2,b-a_1;b)\) (checked). Its dual is the \(\Gamma\)-invariant character \(\xi^\vee\) of \(\widehat M\): \(e_1^*+e_2^*\) on \(\widehat T\), or the determinant of the first block on \(\widehat M_1\). Central-character compatibility gives \(\omega_\tau\circ\xi\leftrightarrow\xi^\vee\circ\phi_\tau\). The latter is a homomorphism, independent of the representing cocycle, and its value at \(s\) is \(\det B_1\). For the Pfaffian, \(M=\mathrm{diag}(B_1,B_2)J\) has upper-right block \(B_1J'\) with \(\det J'=1\). So \(A_1M-(A_1M)^t=\bigl(\begin{smallmatrix}0&B_1J'\\-(B_1J')^t&0\end{smallmatrix}\bigr)\), whose Pfaffian is \(-\det B_1\).

(3) For diagonal \(B\), \(\mathrm{Pf}(AM-(AM)^t)=-(a_1b_1+a_4b_4)(a_2b_2+a_3b_3)\). Moreover \(B\theta(B)=\phi(s^2)\) gives \(b_4=b_1/\mu_1(s^2)\) and \(b_3=b_2/\mu_2(s^2)\). Insert \(b_1b_2=\lambda(t_{x_s})\) from (2).

(4) The sign changes come from \(\chi_a(t_x)=\delta(x)=-1\) and from \(\det(iB_1)=-\det B_1\). The restriction statements are Lemmas 1.1(4) and 1.3. For the parameters: tempered packets of parameters factoring through the torus are the constituents of the corresponding unitary principal series. This is [Mok, Proposition 3.4.4](https://arxiv.org/pdf/1206.0882#page=74) (whose proof is [Arthur, Proposition 2.4.3](https://www.ams.org/books/coll/061/)) for \(U\), and Arthur's construction for quasi-split \(\mathrm{SO}_6^\delta\), at the level of \(\Sigma_0\)-orbits. Combine this with naturality of the torus correspondence for \(T_U\to T_H\) and \(T_{\mathrm{SO}}\to T_H\). \(\square\)

The joint Pfaffian of [§4 there](even-projective-unitary-joint-pfaffian.md#4-arbitrary-semisimple-restriction-the-exact-criterion-including-deligne-monodromy) is therefore, on these loci, the central character of the inducing datum at one outer element. Formula (3) also recovers the toral two-orientation criterion. If \(\mu_1=\mu_4\), then \(a_1=a_4\) for every \(A\in\mathcal A\), and the first factor vanishes identically exactly when \(\mu_1(s^2)=-1\).

*Klingen parabolic.* Here \(t_x\) is not central in the Levi, and \(Z(M_2)(k)\subset U^0\). The orientation of \(\operatorname{Ind}_{P_2}\tau\) is the orientation of the \(\mathrm{GU}(1,1)\)-factor of \(\tau\), that is, the twist ambiguity of \(\mathrm{PGU}(1,1)\simeq\mathrm{PGL}_2\). It is fixed by the \(\mathrm{GL}_2\) correspondence.

## 3. Theorem B: oriented matching on the tempered principal-series locus

**Hypotheses.** Use exactly those of [the multiplicity theorem](even-projective-unitary-multiplicity.md): \(E/F\) CM, \(H=\mathrm{PGU}(2,2)\), and the classical GL package GL1–GL4 at the pinned revision of [the unitary theorem, §2](pure-inner-unitary.md#2-independent-hypotheses-and-their-roles). The inputs are Mok's and Arthur's classifications, Atobe–Gan and Jiang–Liu as recorded in [the GSpin₆ square proof, §2](even-gspin-square.md#2-the-rank-three-and-rank-four-orthogonal-input), together with Asgari–Shahidi and Labesse–Schwermer as in the weak theorem. Let \(\rho\) be a geometric section with \(R=\rho|_{\Gamma_E}\) and \(\Lambda^2R\) absolutely irreducible. Let \(\pi\) be its globally generic cuspidal representation, unique and of multiplicity one by [§1 there](even-projective-unitary-multiplicity.md#1-exactly-one-globally-generic-actual-representation-for-each-oriented-weak-parameter). Its \(U_4\) shadow is \(\rho_v\) as a \(\mathrm{GL}_4\rtimes W\)-class and its \(\mathrm{SO}_6\) shadow is \(W\circ\rho_v\) as an \(O_6\)-class at every finite \(v\), by [§2 there](even-projective-unitary-multiplicity.md#2-strong-comparison-of-the-two-companion-shadows).

**Definition.** A finite place \(v\) nonsplit in \(E\) is a **collision place** if \(\rho_v\not\simeq\rho_v\otimes a\) and \(W\circ\rho_v\simeq W\circ\rho_v\otimes\delta_v\). Write \(C(\rho)\) for the set of collision places.

**Theorem B.** Let \(v\) be nonsplit in \(E\), and suppose \(\rho_v\) is bounded, has \(N=0\), and \(\rho_v|_{W_{E_w}}\) is a sum of characters.

1. \(\pi_v\) is tempered and is the generic constituent of \(\operatorname{Ind}_B^H\lambda_v\) for a unitary \(\lambda_v\), unique up to \(W(H,T)\). Its parameter in [Solleveld, Theorem 7.1](https://www.math.ru.nl/~solleveld/PrincipalSeriesQS.pdf#page=41) is \((\phi_{\lambda_v},N=0)\). This equals its Fargues–Scholze parameter ([FS, Theorem I.9.6(i),(viii)](https://www.math.uni-bonn.de/people/scholze/Geometrization.pdf)).
2. \(\phi_{\lambda_v}\in\{\rho_v,\rho_v\otimes a\}\) as \(\mathrm{SL}_4\)-classes.
3. If \(v\notin C(\rho)\), then \(\phi_{\lambda_v}\simeq\rho_v\). Equivalently, by Theorem A(3), \(\lambda_v(t_{x_s})\) equals the orientation invariant \(b_1b_2\) of \(\rho_v\) written in the antidiagonal arrangement attached to \(\lambda_v\). Every joint Pfaffian of the actual local component then agrees with that of the arithmetic section.
4. An unramified nonsplit place, and more generally a place where some \(\Gamma_{F_v}\)-stable isotypic component of \(\Lambda^2R_v\) is irreducible, is never in \(C(\rho)\) (Corollary 4.2).

*Proof.* Let \(\sigma_v\) be the local component of the generic unitary cusp in \(\pi|_N\). It is a constituent of \(\pi_v|_{U^0}\), and its Mok parameter is the \(\mathrm{GL}_4\)-class of \(\rho_v\), which is toral and bounded. By [Mok, Proposition 3.4.4](https://arxiv.org/pdf/1206.0882#page=74) with the torus Levi, \(\sigma_v\) is a direct summand of the unitary \(\operatorname{Ind}_{B^0}^{U^0}\lambda_U\), with \(\lambda_U\leftrightarrow\) the \(\mathrm{GL}_4\)-image of \(\rho_v\). Since \(\operatorname{Hom}_{U^0}(\pi_v,\sigma_v)\ne0\), Frobenius reciprocity and Lemma 1.3(3) place \(\pi_v\) in \(\operatorname{Ind}\lambda\oplus\operatorname{Ind}(\lambda\chi_a)\). Let \(\lambda_v\in\{\lambda,\lambda\chi_a\}\) be the one containing it.

For (1): [Solleveld, Lemmas 7.6 and 7.7](https://www.math.ru.nl/~solleveld/PrincipalSeriesQS.pdf#page=43) give a bounded parameter with infinitesimal part \(\phi_{\lambda_v}\). Because \(\phi_{\lambda_v}\) is bounded, \(\mathrm{Ad}\,\phi_{\lambda_v}(\mathrm{Frob})\) has no eigenvalue \(q^{\pm1}\), so \(V_{\tilde\phi}=\{1\}\) and \(N=0\). By [Lemma 7.3](https://www.math.ru.nl/~solleveld/PrincipalSeriesQS.pdf#page=42) the generic member has trivial enhancement. Fargues–Scholze is compatible with tori and parabolic induction, so it gives the same semisimple parameter.

For (2): naturality of the torus correspondence for \(T_U\to T_H\) shows that the \(\mathrm{GL}_4\)-image of \(\phi_\lambda\) is \(\phi_{\lambda_U}\), which is \(\mathrm{GL}_4\)-conjugate to \(\rho_v\). The two \(\mathrm{SL}_4\)-classes in that fibre are \(\rho_v\) and \(\rho_v\otimes a\), and \(\phi_{\lambda\chi_a}=\phi_\lambda\otimes a\) ([Solleveld, Lemma 7.5](https://www.math.ru.nl/~solleveld/PrincipalSeriesQS.pdf#page=42)).

For (3): by Lemma 1.3(2), \(f^*\pi_v\subset\operatorname{Ind}_{B_{\mathrm{SO}}}(f^*\lambda_v)\). By Theorem A(4) every constituent has Arthur parameter \(W\circ\phi_{\lambda_v}\) as an \(O_6\)-class. These constituents are \(H(k)\)-conjugate, so they share one parameter, and by the global \(\mathrm{SO}_6\) shadow it is \(W\circ\rho_v\). If \(\phi_{\lambda_v}=\rho_v\otimes a\), this reads \(W\circ\rho_v\otimes\delta\simeq W\circ\rho_v\), so \(v\in C(\rho)\).

Part (4) is Corollary 4.2. \(\square\)

At split \(v\), \(H(F_v)\simeq\mathrm{PGL}_4(F_v)\) and \(U^0=H(F_v)\). The \(\mathrm{GL}_4\)-class of an \(\mathrm{SL}_4\)-valued parameter is a single \(\mathrm{SL}_4\)-class, so there is nothing to orient.

**Corollary B.1.** Suppose that at every finite nonsplit place where \(\rho\) ramifies, \(\rho_v\) is bounded, toral with \(N=0\), and not of the collision shape in Corollary 4.3. Then, at every finite place, the intrinsic (Solleveld = Fargues–Scholze) oriented parameter of the actual local component \(\pi_v\) equals \(\rho_v\). This includes \(\mathrm{SL}_4\)-conjugacy at the ramified places, not just companion matching.

**Proposition B.2 (Levi descent; conditional).** Suppose instead that \(\rho_v\) is bounded and factors through \({}^LM_1\) as a discrete parameter of the Siegel Levi.

1. *Unconditionally*, \(\pi_v\) is a constituent of \(\operatorname{Ind}_{P_1}\tau\) for a tempered \(\tau\) whose \(M_1^0\)-restriction is fixed by the \(U_4\) shadow, and \(\iota\circ\phi_\tau\in\{\rho_v,\rho_v\otimes a\}\). The proof is the same, using Mok's Proposition 3.4.4 for the \(\mathrm{GL}\)-type Levi \(R_{E/F}\mathrm{GL}_2\) and Lemma 1.3.
2. Assume (Comp\(_{\mathrm{SO}_4}\)): on \(f^*\tau\), Arthur's correspondence for the orthogonal Levi \(\mathrm{GL}_1\times\mathrm{SO}_4^\delta\) agrees with the correspondence induced from \(\mathrm{GL}_2(E_w)\). Then, off \(C(\rho)\), \(\iota\circ\phi_\tau\simeq\rho_v\) and \(\omega_\tau(t_{x_s})=\det B_1(\rho_v)\).

Assumption (Comp\(_{\mathrm{SO}_4}\)) is an Asai-sign identification on \(\mathrm{SO}_4^\delta\). I have not located a reference that states it, and I do not claim it. The analogous Klingen statement needs Mok's \(U(1,1)\) correspondence to agree with the one coming from \(\mathrm{GU}(1,1)\simeq(\mathrm{GL}_2\times R_{E/F}\mathbf G_m)/\mathbf G_m\). Steinberg-type \(\tau\) on the Siegel Levi covers parameters such as \(\mu\boxtimes S_2\oplus\mu'\boxtimes S_2\). The regular case \(\chi\boxtimes S_4\), discrete for \(H\), is not covered.

## 4. Theorem C: the exact collision locus

**Lemma 4.1.** Two semisimple representations of a group into \(O(V,b)\) that are \(\mathrm{GL}(V)\)-isomorphic are \(O(V,b)\)-conjugate.

*Proof.* Transport \(b\) by an intertwiner \(A\) to an invariant form \(b'=b(T\cdot,\cdot)\), with \(T\) invertible, \(b\)-selfadjoint, and in the commutant \(\mathcal C\). The algebra \(\mathcal C\) is semisimple, so \(T=S^2\) with \(S\in\mathbf C[T]\subset\mathcal C\) selfadjoint. Then \(b'=b(S\cdot,S\cdot)\), and \(AS^{-1}\) is an isometric intertwiner. \(\square\)

**Theorem C.** Let \(\phi:W_k\times\mathrm{SL}_2\to{}^LH\) be a Frobenius-semisimple parameter with two orientations. The following are equivalent.

- (a) \(W\circ\phi\simeq(W\circ\phi)\otimes\delta\).
- (b) \(r\circ\phi\simeq r\circ(\phi\otimes a)\) for every finite-dimensional algebraic representation \(r\) of \({}^LH\). The same holds jointly with any \(\tau:W_k\times\mathrm{SL}_2\to\mathrm{GL}_k\), for every \(r\) of \({}^LH\times\mathrm{GL}_k\). Hence all parameter-side Rankin–Selberg and Langlands–Shahidi \(L\)-, ε- and γ-factors of the two orientations agree.
- (c) \(\mathrm{Pf}(M_x-M_x^t)=0\) for every outer \(x=(w,h)\) with \(h\) semisimple. Equivalently \(\phi(x^2)\) has eigenvalue \(-1\). Equivalently \(\phi(x)\) and \((\phi\otimes a)(x)\) are \(\mathrm{SL}_4\)-conjugate for every such \(x\) (elementwise conjugacy).
- (d) There is \(\kappa:W_k\to\{\pm1\}\) with \(\phi\otimes a\simeq\phi\otimes\kappa\) (**Case I**, a self-twist), or with \(\phi\otimes a\simeq\theta\circ\phi\otimes\kappa\) (**Case II**, an outer twist).

In Case I, \(R\simeq R\otimes\kappa|_{W_e}\) with \(\kappa|_{W_e}\ne1\). In Case II, \(R\simeq R^\vee\otimes\kappa|_{W_e}\).

*Proof.* (a)⇔(c). The outer trace of \(W\) is \(\operatorname{tr}(\Lambda^2(M_x)C)=-\mathrm{Pf}(M_x-M_x^t)\) ([orientation note, Prop. 1](even-projective-unitary-orientation.md#1-an-exterior-power-companion-detects-the-outer-sign); rechecked). Twisting by \(\delta\) changes only the outer sign. Both sides are semisimple, so they are determined by characters, and the characters are polynomial in the \(\mathrm{SL}_2\)-variable, so semisimple \(h\) suffice. By Prop. 1 there, \(\mathrm{Pf}\ne0\) iff \(\phi(x^2)+I\) is invertible.

(c)⇒(b). Outer elements \((B,w)\) and \((iB,w)\) have the same semisimple cosquare \(S\). If \(S\) has a \(-1\)-eigenspace, the congruence stabilizer of \(M\) contains a reflection of determinant \(-1\) ([weak theorem, §4](even-projective-unitary-pgu4.md#4-why-equality-of-both-companions-identifies-the-connected-unramified-class)). Composing it with the scalar \(zI\), \(z^2=i\), gives an \(\mathrm{SL}_4\)-conjugator. Inner elements are equal. Elementwise conjugacy by \((g_x,1)\) gives equal characters for every \(r\), jointly with \(\tau\), on a dense set, hence everywhere.

(b)⇒(a) is trivial.

(a)⇒(d). By Lemma 4.1, \(W\circ(\phi\otimes a)=W\circ\phi\otimes\delta\) is \(O_6\)-conjugate to \(W\circ\phi\). Lift the conjugator through \(W\) to some \(y\). The quotient of \(y(\phi\otimes a)y^{-1}\) by \(\phi\) is a homomorphism to \(\ker W=\{\pm I\}\), trivial on \(\mathrm{SL}_2\); call it \(\kappa\). If \(y\in\mathrm{SL}_4\), this is Case I. Otherwise \(y\in\mathrm{SL}_4\cdot(I,c)\), conjugation by \((I,c)\) is \(\theta\), and since \(\theta(a)\) is cohomologous to \(a\), this is Case II.

(d)⇒(a). \(W\circ(\phi\otimes\kappa)=W\circ\phi\), \(W\circ\theta\phi=\mathrm{Ad}(T)\circ W\circ\phi\), and \(W\circ(\phi\otimes a)=W\circ\phi\otimes\delta\).

For the last sentence, restrict to \(W_e\), where \(a=1\) and \(\theta(R)\simeq R^\vee\). If \(\kappa|_{W_e}=1\) then \(\kappa\in\{1,\delta\}\) and \(\phi\otimes a\simeq\phi\), a contradiction. \(\square\)

**Corollary 4.2 (never collisions).** \(v\notin C(\rho)\) in each of these cases:

- \(\rho_v\) is unramified. The outer Frobenius has cosquare without eigenvalue \(-1\) exactly when there are two orientations. So condition (c) of Theorem C fails at the Frobenius.
- Some \(\Gamma_{F_v}\)-stable isotypic component of \(\Lambda^2R_v\), as a \(W_e\times\mathrm{SL}_2\)-representation, is irreducible. Its two extensions differ by \(\delta\), and multiplicity one prevents a match elsewhere. In particular this covers \(\Lambda^2R_v\) irreducible, and \(R_v=\tau\boxtimes S_d\) irreducible with \(d\in\{2,4\}\), where the summands \(\det\tau\boxtimes S_3\) and \(\tau^2\boxtimes S_5\) occur once ([multiplicity note, §2](even-projective-unitary-multiplicity.md#2-strong-comparison-of-the-two-companion-shadows)).
- There is no quadratic character \(\kappa_e\) of \(W_e\) extending to \(W_k\) with either \(\kappa_e\ne1\) and \(R_v\simeq R_v\otimes\kappa_e\), or \(R_v\simeq R_v^\vee\otimes\kappa_e\) (here \(\kappa_e=1\) is allowed).

**Corollary 4.3 (toral collisions, explicit).** Let \(\phi\) be toral with two orientations, \(N=0\), and characters \(\mu_1,\dots,\mu_4\) in antidiagonal order. Write \(\mu^s=\mu\circ\mathrm{Ad}(s)\). Then \(\phi\) is a collision iff there is a nontrivial quadratic character \(\kappa_e\) of \(W_e\) with

\[
\mu_1\mu_1^{s}=\mu_2\mu_2^{s}=\kappa_e,\qquad \mu_1(s^2)=-\mu_2(s^2)\in\{\pm1\}.
\]

Every toral collision is then of Case I, with \(\kappa\) either extension of \(\kappa_e\). An explicit determinant-one conjugator is \(g=w_0\,\mathrm{diag}(d)\), where \(w_0\) is the reversal and \(d_1d_4=-i\kappa(s)\mu_1(s^2)\), \(d_2d_3=-i\kappa(s)\mu_2(s^2)\).

*Proof.* By Theorem A(3), the outer Pfaffian at \(hs\) is \(-b_1b_2\bigl(\mu_1(h)+\mu_4(h)\mu_1(s^2)^{-1}\bigr)\bigl(\mu_2(h)+\mu_3(h)\mu_2(s^2)^{-1}\bigr)\). So collision means \(W_e=Z_1\cup Z_2\), where \(Z_1=\{f_1=-1\}\) and \(Z_2=\{f_2=-1\}\), with \(f_1=\mu_4/(\mu_1\mu_1(s^2))\) and \(f_2=\mu_3/(\mu_2\mu_2(s^2))\). Each \(Z_j\) is empty or a coset of \(\ker(\mu_{5-j}/\mu_j)\).

\(Z_j=W_e\) would mean \(\mu_j=\mu_{5-j}\) and \(\mu_j(s^2)=-1\), which allows only one orientation. Now use a lemma: if a group is a union of two cosets of proper subgroups, \(G=H_1\cup cH_2\), then \(c\notin H_2\) (a group is not a union of two proper subgroups). Hence \(H_2\subset H_1\). For \(y\notin H_1\), \(yH_1\subset cH_2\), hence \(H_1\subset H_2\). So both subgroups are one index-two subgroup and the cosets are complementary. Therefore \(f_1=\pm\kappa_e\) and \(f_2=\mp\kappa_e\). Evaluating at \(h=1\) gives the displayed conditions, and the converse is clear.

The character \(\kappa_e\) is \(s\)-invariant with \(\kappa_e(s^2)=\mu_1(s^2)^2=1\), so it extends to a quadratic \(\kappa\). The conjugator is verified directly; its determinant is \(-\mu_1(s^2)\mu_2(s^2)=1\). \(\square\)

The check enumerates 51,281 finite toral sections over \(K=(\mathbf Z/m)^r\) with involutive outer actions (\(m\le8\)). It confirms the following with zero mismatches:

- the two-orientation criterion;
- (a)⇔(d), decided by exact monomial conjugacy;
- Corollary 4.3.

The search finds 955 collisions, all of them Case I. In every one of them Case II holds as well, although this is not claimed in general.

## 5. Theorem D: why the inputs cannot decide a collision place

**Theorem D.** Let \(v\in C(\rho)\) with \(\rho_v\) bounded toral and \(N=0\). Let \(X_+\) and \(X_-=X_+\otimes\chi_a\) be the generic tempered representations with Solleveld parameters \(\rho_v\) and \(\rho_v\otimes a\). By Theorem B, \(\pi_v\in\{X_+,X_-\}\). Then:

1. \(X_+|_{U^0}=X_-|_{U^0}\) is irreducible and \(H(F_v)\)-stable, with one Mok parameter.
2. \(X_-\simeq X_+\otimes\chi_\kappa\) (Case I, [Solleveld 7.3, 7.5](https://www.math.ru.nl/~solleveld/PrincipalSeriesQS.pdf#page=42)). Hence \(X_-\) and \(X_+\) have **isomorphic restrictions** to \(f(\mathrm{SO}(V_6)(F_v))\) and to the image of \(\mathrm{GSpin}_6^\delta(F_v)\), by Lemma 1.1(4). For a general (non-toral) Case II collision, the Arthur \(\mathrm{SO}_6\)-parameters still coincide as \(O_6\)-classes, by Theorem C(a).
3. All parameter-side companions and twisted γ-factors coincide, by Theorem C(b). This includes any local–global statement formulated through a composite \(r\circ\phi\). An example is the action of \(W_{F_v}\) on the cohomology of the \(\mathrm{GU}(2,2)\) Shimura varieties, through \(r_\mu\), which restricts to \(\Lambda^2\) on \(\mathrm{SL}_4\).
4. **Xu's residual ambiguity.** [Xu, Theorem 1.2](https://arxiv.org/pdf/1503.04897#page=3) fixes \(\mathrm{GSO}_6^\delta\) packets only up to twisting by \(\mathcal X=\mathrm{Hom}(\widetilde G(F)/Z_{\widetilde G}(F)G(F),\mathbf C^\times)\), and only as \(\Sigma_0\)-orbits. These are exactly the moves \(\chi_\kappa\) and \(\theta\). By Theorem C(d), \(X_\pm\) lie in the \(\mathcal X\)-twists of a single packet \(\bar\Pi_{\tilde\phi}\). Off \(C(\rho)\) they lie over different \(\mathrm{SO}_6\)-parameters. So **collision = the orientation flip becomes one of Xu's moves**.
5. **Flip invariance.** Let \(\pi^{\flat}=\pi\otimes\chi_{a,v}\), the twist at \(v\) only. It has the same restriction to \(U^0(\mathbf A)\) as \(\pi\) and isomorphic restriction to \(f(\mathrm{SO}(V_6)(\mathbf A))\), with the same companions at every place. Yet \(\pi^\flat\not\simeq\pi\). Also \(\pi^\flat\not\simeq\pi\otimes\chi_H\), because they differ at a positive-density set of inert places ([orientation note, §2](even-projective-unitary-orientation.md#2-the-arithmetic-orientations-really-differ-at-finite-places)). So \(\pi^\flat\) is not one of the two globally generic cusps with this unitary base change.

Consequently, an argument whose local input at \(v\) consists only of the \(U_4\)- or \(\mathrm{SO}_6\)/\(\mathrm{GSpin}_6\)-restriction, any family of ordinary companions, γ-factors, or Xu's packets cannot decide \(\pi_v\in\{X_+,X_-\}\). Such data cannot distinguish \(\pi\) from the non-automorphic \(\pi^\flat\). A proof must use automorphy on \(H\) itself, through the rational outer elements of \(H(F)\), by a mechanism that is invisible in all of these data.

*Proof.* Part (1) is Lemma 1.2. In part (2), \(X_-=\pi(\phi\otimes a,1)=\pi(\phi\otimes\kappa,1)=X_+\otimes\chi_\kappa\). Part (3) is Theorem C. Part (5) combines (1)–(3) at \(v\) with identity at the other places. \(\square\)

## 6. Stress tests

**The dyadic example** ([multiplicity note, §3](even-projective-unitary-multiplicity.md#3-a-local-collision-invisible-to-every-ordinary-companion)). Reorder the basis by the even permutation \((f_1,f_2,f_3,f_4)=(e_1,e_3,e_4,e_2)\). Then \(M\) is antidiagonal and \(B=\mathrm{diag}(i,-1,1,i)\), so the section is toral exactly as anticipated, with orientation invariant \(b_1b_2=-i\). The characters on \((a,b,d)\) are \((-1,1,1),(-1,1,-1),(1,-1,-1),(1,-1,1)\).

- **Joint tests.** \(P_{12}=(I-R(a))/2\in\mathcal A\) gives \(\mathrm{Pf}=i\), and \(I+R(a)\) reproduces the note's \(-4i\). Both change sign under \(\phi\otimes a\). All eight single outer Pfaffians vanish.
- **Case I.** \(\kappa(a)=\kappa(b)=-1\), \(\kappa(d)=1\), \(\kappa(s)=\pm1\). Corollary 4.3 holds with \(\kappa_e=\mu_1\mu_1^s\), \(\mu_1(d)=1=-\mu_2(d)\). The conjugator \(w_0\,\mathrm{diag}(-i\epsilon,i\epsilon,1,1)\) has determinant one and conjugates \(\phi\) to \(\phi\otimes a\kappa\) on all 16 elements. Its \(\Lambda^2\) lies in \(\mathrm{SO}_6\) and conjugates \(W\circ\phi\) to \(W\circ\phi\otimes\delta\).
- **Case II** also holds, with \(\kappa'|_K=1\) and determinant-one monomial conjugators.
- **Which \(\kappa\).** \(\ker\kappa\cap K=\langle ab,d\rangle\) fixes \(\sqrt3=\sqrt x\sqrt{c(x)}\). The element \(s\) fixes \(\sqrt3\) and negates \(\sqrt{-3}\). So \(\kappa=\delta_{\mathbf Q_2(\sqrt3)}\) for \(\kappa(s)=1\) and \(\kappa=\delta_{\mathbf Q_2(i)}\) for \(\kappa(s)=-1\). Both are ramified.

Hence \(X_-\simeq X_+\otimes\chi_\kappa\) for \(\kappa=\delta_{\mathbf Q_2(\sqrt3)}\) (concretely \(\chi_\kappa=\kappa\circ\mathrm{sim}_O\)), with \(X_+\not\simeq X_-\), yet with equal restrictions to \(U^0\) and isomorphic restrictions to \(f(\mathrm{SO}(V_6)(\mathbf Q_2))\). This is an **explicit counterexample to the strongest plausible intermediate claim**: "the actual \(U_4\)- and \(\mathrm{SO}_6\)-restrictions of a generic local representation of \(\mathrm{PGU}_4\), not merely their parameters, determine it among its \(\chi_a\)-twists." It holds even though \(U^0\) and \(f(\mathrm{SO}(V_6)(\mathbf Q_2))\) together generate \(H(\mathbf Q_2)\): the only nontrivial character trivial on \(U^0\) is \(\chi_a\), and it restricts to \(\delta\circ\mathrm{sn}\ne1\) on the orthogonal image.

**Irreducible nonzero monodromy.** Take \(\chi\boxtimes S_4\) with \(M=J\). The outer Pfaffian at \((s,\mathrm{diag}(t,t^{-1}))\) is \(-(t^3+t^{-3})(t+t^{-1})\ne0\) (checked), so there is no collision. More generally Corollary 4.2 applies whenever the \(S_3\) or \(S_5\) block occurs once. At such places the \(U_4\)/\(\mathrm{SO}_6\) shadows already fix the orientation ([multiplicity note, §2](even-projective-unitary-multiplicity.md#2-strong-comparison-of-the-two-companion-shadows)). The parameter \(\chi\boxtimes S_4\) is discrete for \(H\), so its intrinsic oriented parameter would be Solleveld's in a principal-series block. Matching that with \(\rho_v\) needs the comparison of Solleveld's and Mok's parameters with nonzero monodromy, which is not proved here.

**Self-twist and outer ambiguity.** These are exactly Cases I and II of Theorem C, which coincide with Xu's two residual moves. In the toral case Case I always occurs. Twisting by \(\chi_a\chi_\kappa\) then fixes the generic local component while acting nontrivially on \(U^0\) through \(\chi_\kappa\). That is the representation-theoretic shadow of a self-twist.

## 7. The missing theorem, isolated

\(\mathrm{(MT}_v)\): **the Fargues–Scholze parameter of \(\pi_v\) is \(\mathrm{SL}_4\)-conjugate to \(\rho_v^{\mathrm{ss}}\).**

It is proved here at split places, at unramified places, and at every non-collision place of Theorem B. At non-toral places off \(C(\rho)\) the shadows determine the orientation, but transferring that to the Fargues–Scholze parameter needs Fargues–Scholze compatibility with Mok's and Arthur's correspondences, which is not invoked here. At collision places it is independent of the listed inputs, by Theorem D.

Grant that the parameter of \(\pi_v\) lies in the \(\mathrm{GL}_4\)-class of \(\rho_v^{\mathrm{ss}}\); Theorem B(2) proves this on the toral locus. Then, by the [joint Pfaffian theorem](even-projective-unitary-joint-pfaffian.md#4-arbitrary-semisimple-restriction-the-exact-criterion-including-deligne-monodromy), \(\mathrm{(MT}_v)\) is equivalent to **one scalar identity**. Pick a single joint test \(A=\sum_jt_j\rho_v(h_j)\) with \(\mathrm{Pf}_{\rho_v}(s;A)\ne0\). For \(g_0\) outer and \(g_1,\dots,g_n\) inner, the function \(f(g_0,\dots,g_n)=\mathrm{Pf}(A'M_{g_0}-(A'M_{g_0})^t)\) with \(A'=\sum_jt_jg_j\) is invariant under diagonal \(\mathrm{SL}_4\)-conjugation. It is therefore an excursion datum for the tuple \((s,h_1,\dots,h_n)\). The identity says that the corresponding excursion operator acts on \(\pi_v\) by \(\mathrm{Pf}_{\rho_v}(s;A)\). On the toral locus it is the sign identity \(\lambda_v(t_{x_s})=b_1b_2(\rho_v)\).

What would supply it:

1. **Excursion-level local–global compatibility over number fields.** In the function-field analogue, V. Lafforgue's global parameters are \(\widehat G\)-conjugacy classes defined by excursion operators. [Genestier–Lafforgue](https://arxiv.org/abs/1709.00978) prove compatibility of the local semisimplified parameters with them. The global Lafforgue parameter must equal \(\rho\): their Frobenius classes agree, their \(U\)-shadows agree, and the alternative \(\rho\otimes a\) is excluded globally because \(\Lambda^2R\) is irreducible. So the analogue of \(\mathrm{(MT}_v)\) would follow there. This is a remark, not used.
2. **A similitude-unitary correspondence.** For \({}^L\mathrm{GU}\), with \(\widehat{\mathrm{GU}}=\mathrm{GL}_4\times\mathrm{GL}_1\) and \(c(g;x)=(\theta(g);\det(g)x)\) (the pinned extension of the torus action dual to §2's cocharacter formula), conjugation by \((g;x)\) sends \((B;1)\) to \((gB\theta(g)^{-1};\det g^{-1})\). So \(\mathrm{SL}_4\)-valued sections are \(\widehat{\mathrm{GU}}\)-conjugate iff they are \(\mathrm{SL}_4\)-conjugate. The similitude coordinate records the orientation, which the \(U\)- and \(\mathrm{GSO}\)-pictures forget. A Mok-type classification of \(\mathrm{GU}(2,2)\), with local–global compatibility, would therefore decide collisions. It is not available and is not assumed here.

## 8. Boundaries and reproducibility

**Proved here.**
- The local dictionary (Theorem A).
- Global oriented matching on the tempered principal-series locus off \(C(\rho)\) (Theorem B, Corollary B.1).
- The exact classification of \(C(\rho)\) (Theorem C, Corollaries 4.2–4.3).
- The barrier (Theorem D).
- The dyadic counterexample to the restriction-determination claim.

**Conditional.** Levi descent (Proposition B.2(2)) depends on the named Levi compatibilities.

**Not proved.**
- \(\mathrm{(MT}_v)\) at collision places.
- That some global \(\rho\) in the irreducible locus actually has a collision place. Local collisions exist (dyadic, and the 955 finite toral types), but globalizing them within the hypotheses is a Grunwald-type realization problem not addressed here.
- Orientation of an intrinsic parameter (Solleveld or Fargues–Scholze) at non-toral places, including \(\chi\boxtimes S_4\) and discrete-series \(\pi_v\). There only the shadow statement of the multiplicity note is available; no intrinsic LLC for \(H\) is used.
- Anything about enhanced packets.

Solleveld's functoriality for central maps is listed as open in [his introduction](https://www.math.ru.nl/~solleveld/PrincipalSeriesQS.pdf#page=5), and it is not used; the comparisons go through tori and Mok/Arthur induction.

Run `python3 -I check_pgu4_ramified_orientation.py`. Parts 1–4 check, by exact rational and Gaussian arithmetic:

1. the toral, Siegel and outer-trace identities, \(T\), and the torus and cocharacter bookkeeping;
2. the dyadic computations above, including both cases and the \(\mathrm{SO}_6\)-conjugacy;
3. the toral search over 51,281 sections;
4. the monodromy example.
