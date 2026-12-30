# Two generic classes in families of quadratic even general spin groups

For every odd \(m\ge 3\) the quasi-split nonsplit \(\mathrm{GSpin}_{2m+2}\) attached to \(\mathbf Q(\sqrt{21})/\mathbf Q\) has infinitely many weak defining transfers of degrees \(2m+2=(2m)+2\) with **exactly two globally generic cuspidal isomorphism classes for a fixed rational Whittaker datum**. A single rational reflection exchanges the classes. They differ locally at precisely \(3\) and \(7\). The transfer forces the connected scalar character, and each of the two occurring full central characters selects one class.

The examples are finite-image inductions. The only residue-symbol relation needed at a varying auxiliary prime follows from Hilbert reciprocity. Section 6 gives explicit \(10+2\) and \(14+2\) examples. Section 7 treats a limitation of a single even-degree induction over the quadratic field and gives a three-block construction for every even \(m\ge4\), starting with \(6+2+2\). Thus the two constructions together provide examples for every even defining dimension at least eight.

These results use cyclic automorphic induction for general linear groups, generic transfer and descent for general spin groups, and local character tests over \(\mathbf Q\). They require neither general GSpin base change nor a conjectural GL reciprocity theorem. They do not count automorphic multiplicities or classify all packets.

## 1. A sufficient local criterion in arbitrary rank

Put
\[
 F=\mathbf Q,\qquad E=F(\sqrt{21}),\qquad \delta=\chi_{21},\qquad
 n=m+1,\qquad G=\mathrm{GSpin}_{2n}^{\delta}.
\]
For this criterion take \(m\ge 2\). The examples will have \(m\ge3\). Let \(C_K=K^\times\backslash\mathbf A_K^\times\), and use normalized induction and local reciprocity with geometric Frobenius. Fix a rational Whittaker datum. Genericity below means a nonzero corresponding global Whittaker coefficient. Distinguish the character on \(Z_G^\circ(\mathbf A)=\mathbf A^\times\) from the character on \(Z_G(\mathbf A)\).

Use the vector defining map of [Hundley–Sayag (HS), (12.0.6)](https://arxiv.org/pdf/1110.6788#page=39). In the semidirect model of the dual group the involution acts by conjugation by the middle-coordinate orthogonal swap \(A\) of determinant \(-1\). The map and determinant are
\[
 (g,w)\mapsto g A^{e(w)},\qquad (-1)^{e(w)}=\delta(w),\qquad
 \det(g A^{e(w)})=\operatorname{sim}(g)^n\delta(w).
\]
Weak transfer means agreement via this map at almost all unramified places.

**Theorem 1.** Let \(\tau=\boxplus_i\tau_i\) have distinct unitary cuspidal GL blocks of degrees \(2d_i\), with \(\sum_i d_i=n\). Require
\[
 \omega_\tau=\delta^{n+1},\qquad
 L^S(s,\tau_i,\operatorname{Sym}^2\otimes\delta^{-1})
 \ \text{has a pole at }1\ \text{for every }i
\]
for sufficiently large finite \(S\). Assume zero finite Deligne monodromy and the following conditions on the ordinary local GL parameters. A pair at \(v\) means \(\lambda,\delta_v\lambda^{-1}\). A character is self-paired if \(\lambda^2=\delta_v\).

| Place | Required total parameter |
|---|---|
| Split finite | \(2n\) characters in pairs, including at least one self-paired character. In particular every self-paired multiplicity is even. |
| Inert unramified | \(2n\) unramified characters. |
| \(3,7\) | \(m\) pairs and the irreducible induction from \(E_v\) of a conductor-one character \(\xi_v\) extending \(\delta_v\). |
| Real | The trivial \(2n\)-dimensional Weil representation. |

Then \(\tau\) has exactly two generic cuspidal preimages on \(G(\mathbf A)\) with connected scalar character \(\delta\). A rational datum-preserving reflection exchanges them. The local classes coincide off \(3,7\) and differ at both. Their full central characters are distinct. Both occur in the same HS descent space for its own datum, and in the transported space for another datum.

The theorem concerns the prescribed connected scalar character. For the constructed families in §§5–7 we also prove that the scalar character is forced. In the two-block case \(\omega_{\tau_{2m}}=\delta^m,\ \omega_{\tau_2}=1\) give precisely the required determinant.

## 2. Descent and the rational reflection

Since \(\delta_3(-1)=\delta_7(-1)=-1\), the Hecke character \(\delta\) is nonsquare. Its value at \(-1\) is \(1\) at every other place. The product of discriminant characters in [HS §12, Main Theorem, even case](https://arxiv.org/pdf/1110.6788#page=39) is
\[
 \prod_i \omega_{\tau_i}\delta^{-d_i}=\delta.
\]
This gives existence for the compatible square class \(a=21\).

In the ambient split \(\mathrm{GSpin}_{4n+1}\) take \(t=\prod_{i=1}^{2n}e_i^*(-1)\). Its orthogonal projection is \(\operatorname{diag}(-I_{2n},1,-I_{2n})\). In [HS Definitions 16.1.8–9 and Lemma 16.1.10](https://arxiv.org/pdf/1110.6788#page=48) and [Theorem 16.3.1(2)](https://arxiv.org/pdf/1110.6788#page=50) the descent and generic characters use, respectively,
\[
 \sum_{i=1}^{n-1}u_{i,i+1}+u_{n,2n}+\tfrac a2u_{n,2n+2},
 \qquad
 \sum_{i=n+1}^{2n-2}u_{i,i+1}+u_{2n-1,2n+2}.
\]
Every indicated entry avoids \(2n+1\), so \(t\) preserves both characters. In the middle \((2n+1)\)-space the defining vector supported at \(2n,2n+2\) is negated. On its orthogonal complement \(t\) acts by \(+1\) on \(e_{2n+1}\) and \(-1\) on the other \(2n-1\) dimensions. This is minus a reflection and induces the desired outer conjugation \(\vartheta\). In type \(D_4\) it preserves the vector node.

Let \(F_f\) be the descent Fourier coefficient of a residual vector \(f\). Rational left invariance and change of variables give
\[
 F_{R(t)f}(g)=F_f(t^{-1}gt).
\]
This uses [HS Definition 5.0.2 and Lemma 5.1](https://arxiv.org/pdf/1110.6788#page=14) for equivariance under the full stabilizer and [Theorem 15.0.12(4)](https://arxiv.org/pdf/1110.6788#page=45) for stability of the residual space. Consequently the space in [Definition 16.1.12](https://arxiv.org/pdf/1110.6788#page=49) is stable under \(\vartheta\). By Theorem 16.3.1 it has a generic constituent and the prescribed weak transfer on every irreducible constituent. The reflection of a chosen generic constituent is a generic constituent of this same space. Section 4 will distinguish the two.

For another rational datum use the adjoint torus, whose simple-root coordinates are \(\mathbf G_m^{n-2}\times\operatorname{Res}_{E/F}\mathbf G_m\). These rescale the generic coefficients transitively. The rational adjoint element lifts to a rational orthogonal similitude by Hilbert 90 for the scalar kernel. Transport by it preserves automorphy, cuspidality and the almost-everywhere transfer, since the conjugation is integral almost everywhere and acts trivially on unramified torus data. Transport the reflection as well. This gives a rational datum-preserving reflection and both classes in the transported space.

## 3. The finite comparison by character twists

Let \(\pi\) be any generic candidate with the specified scalar and weak transfer. By [Asgari–Shahidi (AS), Theorem 3.3](https://arxiv.org/pdf/1101.3467#page=10), the exceptional set of the transfer consists of finite places. [AS Theorem 5.11 and Corollary 5.15](https://arxiv.org/pdf/1101.3467#page=25) give the isobaric transfer. Uniqueness of GL isobaric support identifies it with \(\tau\), including its components at the exceptional places. We now compare local gamma factors directly by their divisors and monomial exponents.

### 3.1. Separation of the rational primes

Take a Hecke character \(\eta\) of \(\mathbf Q\). The maximal Levi \(\mathrm{GL}_1\times G\) in \(\mathrm{GSpin}_{2n+2}^\delta\) contributes only the defining pair factor. The possible exterior square of the one-dimensional test is zero. Use the partial functional equation, rationality and multiplicativity of [Shahidi, Annals 132 (1990), Theorem 3.5, (3.11)–(3.14)](https://www.math.purdue.edu/~fshahidi/articles/Shahidi%20%5B1990%2C%2058pp%5D---A%20proof%20of%20Langlands%27%20conjecture%20on%20Plancherel%20measures%2C%20complementary%20sereis%20of%20p-adic%20groups.pdf#page=18). The [proof of AS Proposition 3.6](https://arxiv.org/pdf/1101.3467#page=11) distinguishes this functional equation from the restrictions used for entireness.

Compare with the GL functional equation for \(\tau\) and the same test, using one additive character throughout. Outside a finite set the Euler factors and their duals agree. At infinity use [AS Proposition 3.12](https://arxiv.org/pdf/1101.3467#page=13), and at good finite places use AS Proposition 3.17. What remains has the form
\[
 \prod_{p\in S_{\rm fin}} R_p(p^{-s})=1,\qquad
 R_p(X)\in\mathbf C(X)^\times ,
 \tag{1}
\]
where \(R_p\) is the ratio of the local gamma factors in matching conventions.

Clear denominators. Different monomials in the variables \(p^{-s}\) give different exponential rates by unique factorization. A finite linear combination of distinct such exponentials vanishes identically only when all coefficients vanish. Equation (1) thus holds in *independent* variables. Fixing the other variables at regular nonzero values shows each \(R_p\) is constant. This identifies both the divisor on \(\mathbf C^\times\) and the power of \(X\) left after the finite Euler factors are removed. The latter matters for conductors.

Every local finite unit character occurs from a Dirichlet character with the appropriate parity at infinity. The remaining unramified modification simply translates \(s\). Hence the conclusion holds for every required local character test. Over a general number field distinct places above the same rational prime could have dependent variables. This is where the proof uses \(\mathbf Q\).

### 3.2. Degree-one support and the residual rank

At a finite place \(v\) write \(k=\mathbf Q_v\) and \(\omega_v=\delta_v\). Choose a **cuspidal-support embedding**
\[
 \pi_v\hookrightarrow
 \operatorname{Ind}_P^G\!\left(\bigotimes_i\rho_i\otimes\sigma_0\right)
\]
in normalized induction, with supercuspidal inducing data. Whittaker heredity gives generic inducing representations. The scalar cocharacter \(e_0^*\) belongs to the residual general spin factor, so its connected scalar character is \(\omega_v\). Multiplicativity gives the external GL contributions in pairs
\[
 \rho_i,\qquad \rho_i^\vee\otimes(\omega_v\circ\det).
 \tag{2}
\]
The split terminal Siegel cases have the same paired contributions. This follows also by reading the two opposite GL blocks of the dual Levi. See [Girsch–Kurinczuk, Theorem 6.3, (6.2) and Lemma 6.7](https://arxiv.org/pdf/2610.31615#page=33) for support compatibility in the higher ranks. We compute the terminal nonsplit torus directly below.

For a residual generic supercuspidal of degree \(2r\), \(r\geq2\), [Asgari–Cogdell–Shahidi, Definition 3.1 and Theorem 3.2](https://arxiv.org/pdf/1412.6191#page=6) apply to both split and nonsplit even general spin groups. The transfer has pairwise distinct supercuspidal GL factors, each individually self-dual with multiplier \(\omega_v\). The residual scalar character is unitary, and the remaining central quotient is finite. In particular there is no residual real norm shift to remove. We use only the character-test part of this transfer.

Here is precisely what those tests see. If \(\eta\lambda\) is unramified, write \(a=(\eta\lambda)(\varpi)\) and \(X=q^{-s}\) for \(q\) the residue cardinality. Counting zeros positively, the Tate gamma divisor on \(\mathbf C^\times\) is
\[
 [a^{-1}]-[q^{-1}a^{-1}].
 \tag{3}
\]
For a ramified character it is empty. Fixing the unit character of the test isolates one inertial class of characters. The difference operator in (3) is injective on finitely supported multiplicity functions, since the orbits of multiplication by \(q\) on \(\mathbf C^\times\) are infinite. This recovers each character with its exact unramified exponent even if there are cancellations between adjacent translates. An irreducible Weil representation of dimension greater than one has no inertia invariants after a character twist. Indeed the invariant space is Weil-stable, and an irreducible unramified representation has dimension one. Such supercuspidal factors produce no character-test divisor.

The assumed GL parameters have zero monodromy. We can therefore count the degree-one contributions of the support on the general spin side against their actual GL character slots. For the rank-one nonsplit residual factor the calculation in §3.3 gives either two such slots or none.

* **Split places.** All \(2n\) slots are detected. Every self-paired character has even multiplicity. The pairs (2) contribute even multiplicities to these characters. A residual supercuspidal transfer of degree at least four would have to contribute distinct self-paired characters once each, contradicting parity.
* **Inert unramified places.** All \(2n\) slots are unramified characters. There are only two unramified solutions of \(\lambda^2=\omega_v\). A residual transfer of degree at least four cannot fit.
* **The places \(3,7\).** Exactly \(2m\) slots are detected. There is no self-paired character because \(\omega_v(-1)=-1\). A residual supercuspidal transfer of degree at least four could contribute no characters and would leave space for at most \(2n-4=2m-2\).

Any external pair (2) with \(\deg\rho_i\ge2\) also costs at least four dimensions without contributing a character, so it is excluded everywhere. The resulting supports are toral.

### 3.3. The terminal nonsplit torus and its normalization

At a nonsplit place put \(D=E_v\) and let \(c\) denote its involution. The group \(\mathrm{GSpin}_2^\delta(k)=D^\times\) is anisotropic modulo its connected scalar center. In [HS Lemma 4.5(4)](https://arxiv.org/pdf/1110.6788#page=12) the two exchanged cocharacters are \(e_n^*\) and \(e_0^*-e_n^*\). Their sum is \(e_0^*\). The full inducing character therefore has coordinates
\[
 (\lambda_1,\ldots,\lambda_m,\zeta),\qquad
 \zeta:D^\times\longrightarrow\mathbf C^\times,\qquad
 \zeta|_{k^\times}=\omega_v .
\]
The terminal defining object is the two-dimensional induction of \(\zeta\). We give the character-test computation, including the argument of the Tate factor.

In the ambient \(D_{n+1}\) calculation for the test coordinate \(1\), the last two absolute coroots are
\[
 e_1^*-e_{n+1}^*,\qquad e_1^*+e_{n+1}^*-e_0^*.
\]
Their conjugate coroot map sends \(x\in D^\times\) to
\[
 e_1^*(N_{D/k}x)\,e_{n+1}^*(x^{-1})
             (e_0^*-e_{n+1}^*)((x^c)^{-1}).
 \tag{4}
\]
In the positive-radical convention its character is \((\eta\circ N_{D/k})\zeta^{-1}\). The other \(2m\) characters are \(\eta\lambda_j^{-1},\eta\lambda_j/\omega_v\). In particular \(|Nx|_k^s=|x|_D^s\) supplies a single Tate variable over \(D\). The derived relative rank-one group for (4) is \(\operatorname{Res}_{D/k}\mathrm{SL}_2\).

[Keys–Shahidi, (2.4), (2.8)–(2.10) and Proposition 3.4](https://www.math.purdue.edu/~fshahidi/articles/Keys%20%26%20Shahidi%20%5B1988%2C%2023pp%5D---Artin%20L-functions%20and%20normalization%20of%20intertwining%20operators.pdf#page=9) give the induced coroot representation and the Tate factor over \(D\), with the Langlands induction constant. That constant depends on the extension and additive character and is independent of \(s\) and of the inducing character. Use compatible root coordinates and the trace additive character on \(D\).

For clarity, in the defining pair convention of [Girsch–Kurinczuk, §6](https://arxiv.org/pdf/2610.31615#page=32) the opposite radical \(\bar r_1=r_1^\vee\) is evaluated with test \(\eta^{-1}\). Applying [their Theorem 4.15(3)](https://arxiv.org/pdf/2610.31615#page=24) to the positive-radical term with test \(\eta^{-1}\) restores the character \((\eta\circ N)\zeta\). The \(2m\) ordinary slots are then \(\lambda_j,\omega_v\lambda_j^{-1}\). The induction normalization removes the inverse Langlands constant in the local coefficient. Also \(\zeta^c=\zeta^{-1}\), since \(\zeta(x)\zeta(x^c)=\delta_v(Nx)=1\). The two conventions give the same terminal induction. We retain the exact dependence on \(s\) throughout. A comparison only up to an arbitrary holomorphic unit would lose the conductor information.

If \(\zeta\) is conjugation-invariant, Hilbert 90 and extension of characters from the norm subgroup give \(\zeta=\lambda\circ N\). The two slots are \(\lambda,\delta_v\lambda\). Otherwise the induction is irreducible and gives no character-test divisor. This proves the assertion about the terminal contribution used in §3.2.

At an inert unramified place \(2n\) unramified slots force the invariant case, with both slots unramified. Thus \(\zeta\) is unramified and determined by its restriction because \(D,k\) have a common uniformizer.

At \(3,7\), invariance would imply \(\lambda^2=\delta_v\) on \(k^\times\), which is impossible. Both terminal inductions are irreducible. After canceling the \(2m\) determined character factors, compare the monomial slopes for the trivial test and a sufficiently ramified test \(\eta\). Write \(\eta_D=\eta\circ N\) and \(a_D\) for the conductor exponent. By the Tate epsilon formula the change in slope, with a common sign depending on the variable convention, is
\[
 f_{D/k}\bigl(a_D(\zeta^{-1}\eta_D)-a_D(\zeta^{-1})\bigr).
 \tag{5}
\]
Here \(f_{D/k}\) is the residue degree from \(q_D^{-s}=(q_k^{-s})^{f_{D/k}}\). The fixed additive-character contribution cancels. The analogous expression holds for \(\xi_v\), using induction of local constants for its GL parameter. Formula (1) gives equality of the slopes for each test. For sufficiently large conductor of \(\eta_D\), the two first terms in the differences are equal to \(a_D(\eta_D)\). Such conductors are unbounded, already by restricting the pullbacks to \(k^\times\), where they become \(\eta^2\) at these odd primes. We obtain
\[
 a_D(\zeta)=a_D(\xi_v)=1.
\]

The two ramified quadratic extensions have the same residue field as the base field at their respective places. A conductor-one extension of \(\delta_v\) is therefore determined on all units. On the uniformizer \(\sqrt{21}\) its two possible values differ by sign and are exchanged by \(c\), since \(\delta_v(-1)=-1\). Thus the terminal character is determined up to conjugation.

## 4. Local uniqueness and rational synchronization

At a split place the \(2n\) slots give an unordered collection of \(n\) pairs. A self-paired slot corrects the parity of any signed permutation. There is consequently one orbit under the even signed Weyl group. This argument also handles repeated characters.

At a nonsplit place the relative Weyl group permutes the \(m\) split pairs and conjugates \(\zeta\) exactly when the number of pair inversions is odd. This follows from the even-sign condition on \(n\) coordinates together with the exchange in HS Lemma 4.5. The \(2m\) character slots at \(3,7\) determine the \(m\) pairs. At an inert unramified place first remove the two determined terminal slots, with multiplicity, to recover the \(m\) pairs. The terminal character there is invariant. At \(3,7\) there are two possible relative Weyl orbits, interchanged by reflection. In fact with no self-paired character, a signed permutation stabilizing the inducing list must change equally many entries in each direction within every two-character orbit, hence has even inversion parity.

The normalized principal series has a unique irreducible constituent generic for the fixed datum. This follows by exactness of twisted unipotent coinvariants and [Casselman–Shalika, Theorems 1.4 and 1.6 (Rodier)](https://numdam.org/item/CM_1980__41_2_207_0.pdf#page=5). Weyl-related inducing data have the same semisimplification, also at singular parameters, by continuation of induced distribution characters from the intertwining-regular locus. Thus there is at most one generic isomorphism class per orbit.

At the real place \(E\) is split. The comparison in AS Theorem 3.3 includes infinity. The defining representation of the split dual group \(\mathrm{GSO}_{2n}(\mathbf C)\) is faithful, so the dual Weil parameter is trivial. It is tempered with connected centralizer and gives a singleton packet on the fixed real group by the real parametrization reviewed in [Kaletha, §2](https://arxiv.org/pdf/1204.0132#page=6). It is reflection-invariant.

Let \(z_V\) be the Clifford volume element of a rational orthogonal basis of the \(2n\)-space. This is a rational central element of \(G\) above \(-I\). Reflection sends it to \(-z_V\). The reflected and original local central characters on \(z_V\) therefore differ by the ratio \(\delta_v(-1)\). In particular the reflected representations are inequivalent at both \(3,7\).

For any two candidates let \(e_v\) be one where a local reflection is needed and zero elsewhere. Both full central characters are trivial on the rational element \(z_V\). Taking their quotient gives
\[
 1=\prod_v\delta_v(-1)^{e_v}=(-1)^{e_3+e_7}.
\]
Thus \(e_3=e_7\). One rational reflection suffices because its local action is already trivial on all the other isomorphism classes. Restricted tensor products determine the global isomorphism classes. Section 2 produced both, and the evaluation just made separates their full central characters. This proves Theorem 1.

## 5. Infinitely many two-block examples

**Theorem 2.** For every odd \(m\ge3\) there are infinitely many distinct transfers as in Theorem 1 with two blocks of degrees \(2m,2\), both monomial of finite image on the Galois side. The weak transfer alone forces the scalar character \(\delta\).

Use \(\Gamma_K\) for the absolute Galois group of \(K\), identify finite-order Hecke characters with Galois characters by reciprocity, and let \(c\) denote the nontrivial element of \(\operatorname{Gal}(E/F)\). Write \(x=(1+\sqrt{21})/2\), so \(x^2=x+5\).

### 5.1. A quartic ray character and degree-two induction

The ordinary class number of \(E\) is one. The Minkowski bound is \(\sqrt{21}/2<2.3\) and \(2\) is inert. A norm \(-1\) unit would solve \(X^2-21Y^2=-4\), impossible modulo three. The smallest totally positive unit greater than one is \(u=(5+\sqrt{21})/2=2+x\), from the least positive \(Y=1\) in the norm-one Pell equation \(X^2-21Y^2=4\). Hence the units are generated by \(-1,u\).

Use the squarefree finite modulus consisting of the ramified primes over \(3,7\) and both primes over \(5\), ordered with \(x=0\) then \(x=1\) at five. Include no infinite places. The product of the four residue-unit groups has order \(2\cdot6\cdot4\cdot4=192\). The generator residues are
\[
 -1=(2,6,4,4),\qquad u=(1,6,2,3).
\]
Here \(u\) has order four modulo the modulus and \(-1\) is outside its cyclic group, so the unit image has order eight. The ordinary ray group has order \(24\).

Let \(\lambda_5\) be the quartic character of \(\mathbf F_5^\times\) taking \(2\) to \(\mathrm i\). Specify the character on the local units by
\[
 (x,y,z,t)\longmapsto
 \left(\frac{x}{3}\right)\left(\frac{y}{7}\right)
                 \lambda_5(z)\lambda_5(t)^{-1}.
 \tag{6}
\]
The values of the first, second and combined last factors on \(u\) are \(1,-1,-1\). The product is one also on \(-1\). Thus (6) defines a Hecke character \(\xi\) of exact order four and the specified conductor, with both real components trivial. We use the idèlic local-unit convention for (6). On rational units the factors at five cancel. The two Legendre characters and the trivial real component give \(\xi|_{C_{\mathbf Q}}=\delta\), since a character trivial on all finite units and at infinity is trivial over \(\mathbf Q\).

At \(3,7\), \(-21\) is a norm of \(\sqrt{21}\), so \(\delta_v(21)=\delta_v(-1)=-1\). The uniformizer values are among \(\mathrm i,-\mathrm i\), exchanged by conjugation. In particular \(\xi^c\ne\xi\). With the large block of §5.2, the representations
\[
 R_2=\operatorname{Ind}_{\Gamma_E}^{\Gamma_F}\xi,\qquad
 R=R_{2m}\oplus R_2
\]
therefore have the desired irreducible degree-two block and multiplicity-free total support.

The two conjugate lines on restriction have the hyperbolic cross pairing of multiplier \(\xi|_{C_F}=\delta\). On \(h\in\Gamma_E\) its multiplier is \(\xi(h)\xi^c(h)=1\), and on \(s\notin\Gamma_E\) it is \(\xi(s^2)=\delta(s)\) by transfer. Thus \(\det R_2=\delta\cdot\delta=1\). At a split finite place the two characters are inverse to one another, so every self-paired multiplicity contributed by this block is even. At all inert unramified places this block is unramified. The ramified places have exactly the irreducible inductions required in §1. Infinity is trivial.

### 5.2. The large block

Choose a prime \(p\nmid 210m\) split in \(E\) and congruent to \(1\bmod 2m\). For instance choose \(p\equiv1\bmod 84m\). Let \(K\) be the unique degree-\(m\) subfield of \(\mathbf Q(\zeta_p)\). It is cyclic, totally real and totally ramified at \(p\), with no other ramification. Then \(L=EK\) is cyclic of degree \(2m\) over \(\mathbf Q\) by coprimality. Fix a generator \(\sigma\) of \(\operatorname{Gal}(L/E)\).

Choose a rational prime \(q\) outside the preceding finite set and distinct from \(p\), splitting completely in the normal closure over \(\mathbf Q\) of the ray class field of \(L\) for modulus \(168\mathcal O_L\) and all real places. Infinitely many such \(q\) exist by [Chebotarev, Milne, ANT, Theorem 8.31](https://www.jmilne.org/math/CourseNotes/ANT.pdf#page=149). By [ray class reciprocity and existence, Milne, CFT, Theorem 3.6](https://www.jmilne.org/math/CourseNotes/CFT.pdf#page=167), a prime \(\mathfrak q\mid q\) of \(L\) has
\[
 \mathfrak q=(a),\qquad a\gg0,\qquad a\equiv1\bmod 168\mathcal O_L.
\]
Let
\[
 b=a/\sigma a,\quad \varepsilon_b=\chi_{L(\sqrt b)/L},\quad
 U=\operatorname{Ind}_{\Gamma_L}^{\Gamma_E}\varepsilon_b,\quad
 R_{2m}=\operatorname{Ind}_{\Gamma_E}^{\Gamma_F}U
       =\operatorname{Ind}_{\Gamma_L}^{\Gamma_F}\varepsilon_b .
\]

At odd finite places the only ramification of \(\varepsilon_b\) is at the two primes in \(\{\mathfrak q,\sigma\mathfrak q\}\). At dyadic places \(b\equiv1\bmod8\) is a square by Hensel's lemma. Its conjugates have ramification supports
\[
 \{g\mathfrak q,g\sigma\mathfrak q\},
 \qquad g\in\operatorname{Gal}(L/F).
\]
These \(2m\) sets are distinct. A translation stabilizing one unordered pair would have to be trivial or interchange its two entries, the latter requiring \(\sigma^2=1\). Thus \(U\) and \(R_{2m}\) are irreducible by the criterion for induction from a normal subgroup, and \(U\not\simeq U^c\).

The induced matrices for \(U\) are signed permutation matrices. On \(\Gamma_L\) the determinant is the product of its \(m\) characters, trivial because \(N_{L/E}b=1\). The determinant therefore factors through an odd-order group with values in \(\{\pm1\}\) and is trivial. In particular \(U\) is special orthogonal. The two transported forms on \(U,U^c\) with opposite signs give \(R_{2m}\) a symmetric form with multiplier \(\delta\). An element outside \(\Gamma_E\) interchanges the two summands with square acting on the first by determinant one, giving \(\det R_{2m}=\delta^m\).

### 5.3. The local checks

**The varying split prime \(q\).** Since \(q\) splits completely in \(L\), all \(2m\) contributions here are characters. At the first \(E\)-place, using the completion at \(\mathfrak q\), the two ramified ones have squareclasses
\[
 a/\sigma a,\qquad \sigma^{-1}a/a .
\]
They coincide. Indeed the quadratic Hilbert symbols over \(L\) satisfy
\[
 1=\prod_w(a,\sigma a)_w
   =\left(\frac{\sigma a}{\mathfrak q}\right)
    \left(\frac{a}{\sigma\mathfrak q}\right)
   =\left(\frac{\sigma a}{\mathfrak q}\right)
    \left(\frac{\sigma^{-1}a}{\mathfrak q}\right).
 \tag{7}
\]
The product formula is global reciprocity for the quadratic character attached to \(a\) evaluated on the principal idèle \(\sigma a\). Both entries are positive at real places and squares at dyadic places. Away from the two indicated odd primes both are units, giving symbol one. At each of the two primes exactly one has valuation one, giving the displayed residue symbol. Thus \((\sigma a)(\sigma^{-1}a)\) is a local square, proving the claim.

The remaining \(m-2\) characters at this \(E\)-place are unramified of order dividing two and have trivial product because \(\det U=1\). Hence the nontrivial unramified quadratic character occurs evenly and the trivial character oddly. At the other \(E\)-place all \(m\) characters are unramified of order dividing two, with the same parity conclusion. Together they have even multiplicity for each quadratic character, including at least two trivial characters. This is why the construction needs no independent prescription of several residue symbols of conjugate primes.

**The cyclotomic prime \(p\).** The two places over \(p\) in \(E\) are totally ramified in \(L/E\). There \(a\) is a unit and \(\sigma\) acts trivially on residues, so \(b\) is a square. The local representation is two copies of the regular representation of the cyclic group of order \(m\), inflated to the Weil group. The only self-paired character in each copy is the trivial character.

**The exceptional places \(3,7\).** Here \(b\equiv1\) modulo every prime above the residue characteristic and is a square. Let \(\kappa\) be a faithful character of \(\operatorname{Gal}(K/F)\). Restrict the regular representation of \(\operatorname{Gal}(L/E)\) to the local decomposition group and induce to \(F_v\). The result is
\[
 R_{2m,v}=(1\oplus\delta_v)\otimes
       \bigoplus_{j=0}^{m-1}\kappa_v^j .
\]
This notation denotes a direct sum of characters, allowing repetitions. Pair \(\kappa_v^j\) with \(\delta_v\kappa_v^{-j}\). No splitting condition on \(3,7\) in \(K\) is required.

**Other places.** At every remaining finite place \(R_{2m}\) is unramified, including at \(2\). At a split place each of the two special orthogonal \(m\)-dimensional systems has inverse pairs, \(-1\) with even multiplicity and \(+1\) with odd multiplicity. Their sum satisfies the split condition. This argument includes \(5\), where the plane contributes its own inverse pair. At inert unramified places all slots are unramified. At infinity \(L\) is totally real and \(b\) totally positive, so the parameter is trivial.

### 5.4. Passage to GL and the pole conditions

Apply cyclic automorphic induction to \(\varepsilon_b\) from \(L/\mathbf Q\) and \(\xi\) from \(E/\mathbf Q\). [Henniart, Théorèmes 3–5 and §§2.6–2.7](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=6) give the unitary inductions and the cuspidality criterion. The full character orbits have sizes \(2m\) and two. Théorème 5 gives local induction at every finite place. In §§1.11–1.12 the local operations correspond to restriction and induction of Weil–Deligne representations. For a product of completion fields take the sum of the local inductions, as also follows from Théorème 6 by its base-change and twisting characterization. Théorèmes 3–4 give the indicated real parameters since restriction at a completely split real place changes no local Weil representation. These finite-image inputs have \(N=0\) everywhere at the finite places.

For each block \(R_j\), the space of invariants of \(\operatorname{Sym}^2R_j\otimes\delta^{-1}\) has dimension one by the exhibited form and Schur's lemma. The partial GL twisted symmetric-square product equals the corresponding finite-image Artin product outside the exceptional set. By Brauer induction the pole order at one of a finite-image Artin representation is its trivial multiplicity. Indeed linearity of the order, induction of Artin factors, nonvanishing of nontrivial Hecke factors at one and Frobenius reciprocity give the assertion on the induced characters. Removed Euler factors are regular and nonzero at one by finiteness of the image. This proves both simple poles without a general Artin holomorphy hypothesis. All assumptions of §1 are now verified.

### 5.5. The transfer forces the connected scalar character

Suppose a competing generic cusp has the same weak transfer and scalar character \(\omega'\). A possible common real norm twist is zero by the fixed unitary GL normalization, or directly by the determinant identity \((\omega')^n\delta=\omega_\tau\). By [AS Theorem 5.11(b)](https://arxiv.org/pdf/1101.3467#page=25) the blocks are individually essentially self-dual with the corresponding symmetric-square poles. Comparing the two self-dualities, \(\eta=\omega'/\delta\) self-twists both blocks. The degree-two determinant implies \(\eta^2=1\). Over \(E\), twisting permutes the two determinant-one degree-\(m\) constituents \(U,U^c\). One may see this directly by Chebotarev on the finite-image representations now that \(\eta\) is quadratic. Hence \(\eta_E^m=1\) for \(\eta_E=\eta\circ N_{E/F}\). Oddness of \(m\) and \(\eta^2=1\) give \(\eta_E=1\) and \(\omega'\) is either \(\delta\) or \(1\).

The untwisted alternative would require an invariant line in \(\operatorname{Sym}^2R_2\) by the same Artin pole calculation. But the irreducible determinant-one \(R_2\) already has its unique invariant bilinear form in the alternating square. Therefore \(\omega'=\delta\).

Distinct choices of \(q\) give distinct large blocks by ramification. This proves Theorem 2.

## 6. Explicit examples for \(\mathrm{GSpin}_{12}\) and \(\mathrm{GSpin}_{16}\)

Use the same plane and \(b=a/\sigma a\). Here we check the local conditions directly. These particular primes need not satisfy the sufficient ray-class splitting prescription of §5.

Let \(g\) be a primitive root modulo \(p\), \(H=\langle g^m\rangle\subset\mathbf F_p^\times\), and
\[
 \theta_j=\sum_{h\in g^jH}\zeta_p^h,\qquad
 a=t+dx+C\theta_0,\qquad \sigma(\theta_j)=\theta_{j+1}.
\]
The index is taken modulo \(m\), and \(x=(1+\sqrt{21})/2\).

| \(m\) | \(p\) | \(g\) | \((t,d,C)\) | \(N_{L/E}(a)\) | \(q=N_{L/F}(a)\) |
|---:|---:|---:|---|---|---:|
| 5 | 41 | 6 | \((123,4,24)\) | \(6476053651+2408961332x\) | 28524360224490781813 |
| 7 | 43 | 3 | \((202,13,56)\) | \(4843542273049314+2478211076626285x\) | 4755571160428126418494664982961 |

Both cyclotomic primes split in \(E\), with square roots of \(21\) given by \(12\bmod41\) and \(8\bmod43\). For \(P_m(X)=\prod_j(X+\theta_j)\), direct multiplication gives
\[
 \begin{aligned}
 P_5(X)&=X^5-X^4-16X^3-5X^2+21X+9,\\
 P_7(X)&=X^7-X^6-18X^5+35X^4+38X^3-104X^2+7X+49.
 \end{aligned}
\]
Multiply in \(\mathbf Z[C_p]\) and use the common coefficient at nonzero exponents together with their root sum \(-1\). Both \(P_5(X+19/4)\) and \(P_7(X+3)\) have strictly positive coefficients. Hence \(\theta_j>-19/4\) and \(\theta_j>-3\), respectively. As \(x>-2\) at both embeddings, both generators are totally positive. Evaluate \(C^mP_m((t+dx)/C)\) for the relative norm, and use \(N_{E/F}(A+Bx)=A^2+AB-5B^2\).

The absolute norms are prime. The respective factorizations of \(q-1\) are
\[
 2^2\cdot3\cdot7\cdot37\cdot41\cdot1487797\cdot150455257
 \quad\text{and}\quad
 2^4\cdot3^3\cdot5\cdot11\cdot43\cdot554531\cdot230128429\cdot36474696803.
\]
The witnesses \(2,17\), respectively, have order \(q-1\) modulo \(q\). The script proves primality by checking these orders and the indicated factors by trial division. Hence \((a)\) is prime of residue degree one. Since \(L/F\) is Galois and unramified there, \(q\) splits completely.

At \(2\) the coefficient \(C\) is divisible by eight and \(a\) is a unit, so \(b\equiv1\bmod8\). At \(3\) in the first example and \(7\) in the second \(C\) vanishes modulo the prime, so \(b\) is a local square. At the other exceptional prime \(K/F\) is inert since \(7^8\equiv37\bmod41\) and \(3^6\equiv41\bmod43\). The local decomposition group in \(L/E\) is then the full cyclic group. The unit squareclass group has order two at odd primes, so \(\sigma\) acts trivially on it and \(a/\sigma a\) is again a square. The calculation at \(p\) in §5.3 applies unchanged.

At \(q\) use the primitive \(p\)-th root \(2^{(q-1)/p}\bmod q\) and the two residues of \(x\), starting with \(-A/B\bmod q\) from the relative norm. These are the residue signs of \(t+dx+C\theta_j\) in increasing order of \(j\). Zero indicates the prime divisor. Plus and minus indicate square and nonsquare units.

| \(m\) | First row | Second row |
|---:|---|---|
| 5 | `0----` | `+++++` |
| 7 | `++++++0` | `+++++++` |

The two neighbors of zero have identical signs, and every adjacent nonzero pair has equal signs. Thus the large block has two equal ramified quadratic characters and \(2m-2\) trivial characters at \(q\). This directly checks the required conclusion of (7).

## 7. Rank range and further families

### 7.1. Limitation on one cyclic induction

The local proof uses \(2n\) character slots at split and unramified inert places, and \(2n-2\) at \(3,7\). The least possible non-toral residual transfer has degree four and at the latter places would leave at most \(2n-4\) slots. The coroot and conductor computations always concern a final plane. Thus for \(n=m+1\ge3\) the proof of Theorem 1 has no parity or upper-rank restriction. At \(m=1\) the proposed determinant-one orthogonal line is trivial and its induction reducible.

There is a precise obstruction to using an even \(m\) in the single cyclic construction. Suppose \(L/E\) is cyclic of even degree \(m\), \(L/F\) Galois, \(U\) induced from a finite character of \(L\) with \(\det U=1\), and \(\xi\) a finite character with \(\xi|_{C_F}=\delta,\ \xi^c\ne\xi\). Then \(\xi^c=\xi^{-1}\), so \(\xi^2\ne1\). Choose \(h\in\Gamma_E\) mapping to a fixed generator of \(\operatorname{Gal}(L/E)\) with \(\xi^2(h)\ne1\). Otherwise the entire generator coset would lie in the kernel, forcing the kernel to contain both the subgroup and a generator.

On both \(U\) and \(U^c\), \(h\) acts by a single monomial \(m\)-cycle. Determinant one forces the product of its occupied entries to be \(-1\). The polynomial \(X^m+1\) has neither \(+1\) nor \(-1\) as a root, and the plane also has neither eigenvalue. Chebotarev in a common finite Galois quotient gives split primes with no self-paired slot. At such primes a signed permutation stabilizing the list must have even inversion parity. The split orientation step of Theorem 1 thus fails for this even-degree substitution. This does not disprove uniqueness for those transfers.

### 7.2. Several odd-degree inductions

Take any list of odd \(h_i\ge3\) with \(\sum_i h_i=m\), using distinct blocks of degrees \(2h_i\) from §5 and the one plane \(R_2\). Choose distinct auxiliary ramification primes avoiding the other conductors. Each large block individually supplies even self-paired multiplicities and a self-paired slot at split places. At \(3,7\) they supply \(\sum_i h_i\) pairs. The determinant and pole conditions follow blockwise. One large block and the plane already force the scalar character by §5.5. In particular every even \(m\ge6\) can use \(3+(m-3)\).

### 7.3. Two different quadratic planes, including \(\mathrm{GSpin}_{10}\)

For **every even \(m\ge4\)** take one large block as in §5 with \(h=m-1\) odd in place of \(m\). Keep \(p,q\) away from \(173,337\). Replace the original plane by two new planes. Their degrees give \(2h+2+2=2m+2\), in particular \(6+2+2\) for \(m=4\). Put
\[
 r=337,\quad s=173,\quad D=\mathbf Q(\sqrt r),\quad D'=\mathbf Q(\sqrt{21r}),
 \qquad \gamma=\chi_{D/F},\quad \gamma'=\chi_{D'/F}=\gamma\delta .
\]
The prime \(r\equiv1\bmod84\) splits in \(E\). The primes \(3,7\) split in \(D\), so \(D'_v=E_v\) there. At \(s\) all three fields split, since \(67^2\equiv337\) and \(59^2\equiv21\pmod{173}\).

Construct finite-order characters \(\lambda,\lambda'\) of \(D,D'\), respectively, with trivial real components. In each case prescribe characters on finite local units, trivial outside the named primes. Once the prescriptions kill the global units, the ordinary ray class sequence gives a character on the image of the residue units. It extends to the finite ray class group because characters of subgroups of finite abelian groups extend. The extension may have larger order. Its restriction to \(C_F\) is determined by the finite unit characters and the real component since \(F=\mathbf Q\).

**On \(D\).** Prescribe Legendre characters at the places with \(\sqrt r\equiv+1\bmod3\) and \(\sqrt r\equiv-1\bmod7\), and an inverse pair of quartic characters at the two places \(\sqrt r\equiv\pm67\bmod s\). These data restrict to \(\delta\). Their product is one on \(-1\). The unit
\[
 u=1015827336+55335641\sqrt r
\]
has norm \(-1\), so it is, up to sign, an odd power of a generator of the free unit group. Its selected Legendre values are \(-1,+1\). Its two residues at \(s\) are \(83,25\), with ratio \(31\). Since \(31^{43}\equiv-1\bmod173\), the combined quartic value is \(-1\). This kills \(u\) and hence the full unit group, since the prescribed character has order dividing four. On \(\sqrt r\) the selected Legendre values are \(+1,-1\) and the quartic contribution is the value on \(-1\), namely \(-1\). As \((\sqrt r)\) is the prime over \(r\), principal idèle triviality forces the unramified local character \(\lambda_r\) to be trivial.

**On \(D'\).** Prescribe only the two Legendre characters at the ramified places above \(3,7\). Again the restriction is \(\delta\). A fundamental unit is \(u'=673+8\sqrt{7077}\). Norm \(-1\) is impossible modulo three, and in \(X^2-7077Y^2=4\) the first positive \(Y\) is \(16\), checked by testing \(1\le Y<16\). Both \(u'\) and \(z=337+4\sqrt{7077}\) have residue one at \(3,7\). The prescribed product also kills \(-1\), and \(N_{D'/F}z=337\). The principal idèle \(z\) therefore forces \(\lambda'_r=1\).

Both characters are noninvariant under their respective involutions. For \(D\) this follows from asymmetric ramification at split places, and for \(D'\) from the conductor-one extension at \(3,7\). Their irreducible induced planes each have cross pairing of multiplier \(\delta\), as in §5.1 using the respective quadratic field. Their determinants are \(\delta\gamma,\delta\gamma'\), whose product is \(\delta\). With the large block the total determinant is \(\delta^{h+1}=\delta^{n+1}\). Degrees and determinants distinguish the three blocks. Cyclic induction and the simple pole argument of §5.4 apply to each.

At \(3,7\) the first plane supplies one pair and the second the required irreducible induction. The inducing character has conductor exponent one. The induced plane has exponent two by the tame quadratic conductor formula. At \(r\) both planes are \(1\oplus\gamma_r\), so their self-paired multiplicities add to even numbers. At any other split place of \(E\), either both fields split and the planes are inverse pairs, or both are unramified quadratic. In the latter case each plane has Frobenius eigenvalues \(+1,-1\), since the restriction on a base uniformizer is trivial. Together these again have even self-paired multiplicities. The odd large block supplies a self-paired slot at every split place. At inert unramified places all blocks are unramified, and infinity is trivial. This verifies Theorem 1.

For scalar forcing, a competing multiplier differs from \(\delta\) by a common self-twist \(\eta\). Either plane gives \(\eta^2=1\) and the odd large block gives \(\eta_E^h=1\). As before, \(\eta=1\) or \(\delta\). The latter cannot self-twist the plane from \(D\). Indeed \(\delta_D=\delta\circ N_{D/F}\) is nontrivial as \(D\ne E\). Twisting must exchange \(\lambda\) and its conjugate, which equals \(\delta_D\lambda^{-1}\) by the restriction condition. This would give \(\lambda^2=1\), contradicted by the quartic local prescription. Thus the scalar is forced. Varying the large block gives infinitely many examples.

### 7.4. Orientation for the two-block examples

Return to Theorem 2. On restriction to \(\Gamma_E\) the four constituents are \(U,U^c,\xi,\xi^c\), two noninvariant orbits. They determine a unique defining GL extension by induction. In particular \(R\delta\simeq R\) as GL representations. The fixed-multiplier forms are equivalent by Schur's lemma and scalar square roots on the two blocks. The orthogonal similitude centralizer consists of scalars \(x_1,x_2\) with \(x_1^2=x_2^2\). Its determinant \(x_1^{2m}x_2^2=(x_1^2)^n\) is always of positive orientation. Hence the full orthogonal similitude class splits into two connected conjugacy classes.

In the restriction coordinates \(\operatorname{diag}(I_m,-I_m,\mathrm i,-\mathrm i)\) preserves the two orthogonal forms and the cross pairing. It commutes with the restriction and anticommutes with the maps interchanging the two constituents of either orbit. Its determinant is \((-1)^m=-1\). Thus the discriminant twist exchanges the two oriented classes.

On the automorphic side write \(\nu_G\) for the Clifford norm. The twist by \(\delta\circ\nu_G\) preserves the connected scalar character and weak transfer, by the scalar square and the defining dual twist. On the rational volume element \(\nu_G(z_V)=(-1)^n21\) modulo squares by the signed discriminant formula. Since \(-21\) is a norm, the local ratio on \(z_V\) is \(\delta_v(-1)^m\). For odd \(m\) this changes the class at \(3,7\), hence the twist is isomorphic to the rational reflection by Theorem 1. This deduction uses the two-class theorem. The central ratio alone would not imply isomorphism.

## 8. Reproducibility and scope

Run `python3 check_quadratic_even_ranks.py` with Python 3.8 or later and assertions enabled. It uses only the standard library. It checks the ray calculation, both period polynomials and norms, two primality certificates, the residue tables and the auxiliary planes' unit and uniformizer calculations. The automorphic arguments and the general ray class construction are mathematical proofs separate from these finite checks.

The two-block construction covers all odd \(m\ge3\). The additional three-block construction covers every even \(m\ge4\), so examples occur for every even defining dimension at least eight. Only the local configurations in Theorem 1 are treated. This gives neither unrestricted generic injectivity for nonsplit general spin groups nor a normalized enhanced local correspondence.
