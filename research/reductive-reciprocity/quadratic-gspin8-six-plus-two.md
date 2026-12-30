# Two generic classes for a quadratic \(\mathrm{GSpin}_8\) family

A defining transfer of degrees six and two can determine a single rational outer orbit on the quadratic quasi-split group of type \({}^{2}D_4\). For the examples below this orbit contains exactly two globally generic isomorphism classes. They differ at precisely \(3\) and \(7\), and their **full central characters are different**. Both occur in one Hundley–Sayag descent space for its own Whittaker datum.

The proof works over \(\mathbf Q\). Character twists determine the degree-one local support, and two rank-one calculations leave only the local reflection choices at \(3,7\). Evaluation on a rational central element synchronizes those choices. We also prove an obstruction to the use of a square half-spin multiplier over the quadratic field. The explicit examples use cyclic GL induction and finite-image Artin representations. They require no general GL reciprocity conjecture or automorphic base change for general spin groups.

## 1. The theorem and the conventions

Put
\[
 F=\mathbf Q,\quad E=\mathbf Q(\sqrt{21}),\quad
 \delta=\chi_{21},\quad G=\mathrm{GSpin}_8^\delta.
\]
Here \(\delta\) is the quadratic Hecke character of \(E/F\). Fix a rational global Whittaker datum. A generic class means a cuspidal automorphic isomorphism class admitting the corresponding nonzero global Whittaker coefficient. Write \(C_K=K^\times\backslash\mathbf A_K^\times\). Use normalized induction and local reciprocity with geometric Frobenius. The connected scalar character of a representation is its restriction to \(Z_G^\circ(\mathbf A)=\mathbf A^\times\). We keep track separately of its character on all of \(Z_G(\mathbf A)\).

The defining transfer uses the vector node of \(D_4\). In \(\mathrm{GSO}_8(\mathbf C)\rtimes\operatorname{Gal}(E/F)\) the involution acts by conjugation by the middle-coordinate swap \(A\) of determinant \(-1\). The defining map is
\[
 (g,w)\longmapsto gA^{e(w)},\qquad (-1)^{e(w)}=\delta(w).
\]
In particular the nonidentity component acts by multiplication by \(A\) in this formula. Its determinant is \(\operatorname{sim}(g)^4\delta(w)\). See [Hundley–Sayag (HS), (12.0.6)](https://arxiv.org/pdf/1110.6788#page=39). A weak defining transfer means agreement with this map at almost all unramified places.

**Theorem.** Let \(\tau=\tau_6\boxplus\tau_2\), with unitary cuspidal GL blocks of the indicated degrees, of central characters \(\delta,1\), respectively. Suppose for both blocks that
\[
 L^S(s,\tau_j,\operatorname{Sym}^2\otimes\delta^{-1})
 \quad\text{has a pole at }1
\]
for sufficiently large finite \(S\). Make the following assumptions on the ordinary, normalized local GL parameters. In this theorem they have zero Deligne monodromy. A character \(\lambda\) is self-paired at \(v\) if \(\lambda^2=\delta_v\).

| Place | Required defining parameter |
|---|---|
| Split finite | Eight characters, stable as a multiset under \(\lambda\mapsto\delta_v\lambda^{-1}\), including at least one self-paired character. Every self-paired character has even multiplicity. |
| Inert unramified | Eight unramified characters. |
| \(3,7\) | The degree-six block consists of three pairs \(\lambda,\delta_v\lambda^{-1}\). The degree-two block is the irreducible induction from \(E_v\) of a conductor-one character \(\xi_v\) extending \(\delta_v\). |
| Real | The trivial eight-dimensional Weil representation. |

Then the generic classes on \(G(\mathbf A)\) with connected scalar character \(\delta\) and weak defining transfer \(\tau\) have the following properties.

* There are exactly two. A single rational reflection preserving the chosen datum interchanges them.
* They are locally isomorphic away from \(3,7\) and locally inequivalent at each of \(3,7\).
* Each occurring full central character selects exactly one class.
* For the datum of HS Theorem 16.3.1 both occur in the same descent space. For a changed datum the argument gives the transported space.

Section 5 constructs infinitely many examples for which all hypotheses hold and even the connected scalar character is forced by the transfer alone. Section 6 counts extensions on the parameter side. Section 7 treats the independent obstruction for the exchanged half-spin nodes.

The conclusions count isomorphism classes. Neither cuspidal multiplicities nor genericity of every constituent of the descent module is asserted.

## 2. Descent and a rational reflection inside the descent space

The finite unit characters of \(\delta\) at \(3\) and \(7\) are the two Legendre characters. Both take \(-1\) to \(-1\), and \(\delta_v(-1)=1\) elsewhere. Thus \(\delta\) cannot be a square of a Hecke character. The two cuspidal blocks are distinct. In [HS §12, Main Theorem, even case](https://arxiv.org/pdf/1110.6788#page=39), use \(n=3+1\), \(\omega=\delta\). The discriminant factors are
\[
 \frac{\delta}{\delta^3}=1,\qquad \frac{1}{\delta}=\delta .
\]
This gives a generic cuspidal descent on the required group with the given weak transfer and scalar character.

We need a little more from the actual construction. In the ambient split \(\mathrm{GSpin}_{17}\), take
\[
 t=\prod_{i=1}^8 e_i^*(-1).
\]
In the coordinates of [HS Definitions 16.1.8–9 and Lemma 16.1.10](https://arxiv.org/pdf/1110.6788#page=48) its orthogonal projection is \(\operatorname{diag}(-I_8,1,-I_8)\). The descent character is
\[
 \Psi_4^a(u)=\psi_0\!\left(
 u_{1,2}+u_{2,3}+u_{3,4}+u_{4,8}+\tfrac a2u_{4,10}\right).
\]
The generic character of [HS Theorem 16.3.1(2)](https://arxiv.org/pdf/1110.6788#page=50) restricts on the descended unipotent to the terms \(u_{5,6}+u_{6,7}+u_{7,10}\) inside \(\psi_0\). In each indicated matrix entry the two diagonal signs agree, so \(t\) preserves both characters.

The middle nine-space occupies positions \(5,\ldots,13\). The vector \(d\) defining the stabilizer is supported on \(8,10\), and \(t\) negates it. On \(d^\perp\) the action is \(+1\) on \(e_9\) and \(-1\) on the remaining seven dimensions. This is minus the reflection with normal \(e_9\). Conjugation therefore induces the required vector-node outer involution \(\vartheta\).

Let \(F_f(g)=\mathrm{FC}_{\Psi_4^a}(f)(g)\) on the descended group for a residual vector \(f\). Rational left invariance and change of variables on the unipotent quotient give
\[
 F_{R(t)f}(g)=F_f(t^{-1}gt).
\]
This uses [HS Definition 5.0.2 and Lemma 5.1](https://arxiv.org/pdf/1110.6788#page=14) for equivariance under the full stabilizer and [Theorem 15.0.12(4)](https://arxiv.org/pdf/1110.6788#page=45) for stability of the residual space. Consequently the space in [Definition 16.1.12](https://arxiv.org/pdf/1110.6788#page=49) is stable under \(\vartheta\). By Theorem 16.3.1 it has a generic constituent and the prescribed weak transfer on every irreducible constituent. The reflection of a chosen generic constituent is a generic constituent of this same space. Section 4 will distinguish the two.

For another rational datum use the adjoint torus, whose simple-root coordinates are \(\mathbf G_m^2\times\operatorname{Res}_{E/F}\mathbf G_m\). These rescale the generic coefficients transitively. The rational adjoint element lifts to a rational orthogonal similitude by Hilbert 90 for the scalar kernel. Transport by it preserves automorphy, cuspidality and the almost-everywhere transfer, since the conjugation is integral almost everywhere and acts trivially on unramified torus data. Transport the reflection as well. This gives a rational datum-preserving reflection and both classes in the transported space.

## 3. The finite comparison by character twists

Let \(\pi\) be any generic candidate with the specified scalar and weak transfer. By [Asgari–Shahidi (AS), Theorem 3.3](https://arxiv.org/pdf/1101.3467#page=10), the exceptional set of the transfer consists of finite places. [AS Theorem 5.11 and Corollary 5.15](https://arxiv.org/pdf/1101.3467#page=25) give the isobaric transfer. Uniqueness of GL isobaric support identifies it with \(\tau\), including its components at the exceptional places. We now compare local gamma factors directly by their divisors and monomial exponents.

### 3.1. Separation of the rational primes

Take a Hecke character \(\eta\) of \(\mathbf Q\). The maximal Levi \(\mathrm{GL}_1\times G\) in \(\mathrm{GSpin}_{10}^\delta\) contributes only the defining pair factor. The possible exterior square of the one-dimensional test is zero. Use the partial functional equation, rationality and multiplicativity of [Shahidi, Annals 132 (1990), Theorem 3.5, (3.11)–(3.14)](https://www.math.purdue.edu/~fshahidi/articles/Shahidi%20%5B1990%2C%2058pp%5D---A%20proof%20of%20Langlands%27%20conjecture%20on%20Plancherel%20measures%2C%20complementary%20sereis%20of%20p-adic%20groups.pdf#page=18). The [proof of AS Proposition 3.6](https://arxiv.org/pdf/1101.3467#page=11) distinguishes this functional equation from the restrictions used for entireness.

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

For a residual generic supercuspidal of degree \(2m\), \(m\geq2\), [Asgari–Cogdell–Shahidi, Definition 3.1 and Theorem 3.2](https://arxiv.org/pdf/1412.6191#page=6) apply to both split and nonsplit even general spin groups. The transfer has pairwise distinct supercuspidal GL factors, each individually self-dual with multiplier \(\omega_v\). The residual scalar character is unitary, and the remaining central quotient is finite. In particular there is no residual real norm shift to remove. We use only the character-test part of this transfer.

Here is precisely what those tests see. If \(\eta\lambda\) is unramified, write \(a=(\eta\lambda)(\varpi)\) and \(X=q^{-s}\) for \(q\) the residue cardinality. Counting zeros positively, the Tate gamma divisor on \(\mathbf C^\times\) is
\[
 [a^{-1}]-[q^{-1}a^{-1}].
 \tag{3}
\]
For a ramified character it is empty. Fixing the unit character of the test isolates one inertial class of characters. The difference operator in (3) is injective on finitely supported multiplicity functions, since the orbits of multiplication by \(q\) on \(\mathbf C^\times\) are infinite. This recovers each character with its exact unramified exponent even if there are cancellations between adjacent translates. An irreducible Weil representation of dimension greater than one has no inertia invariants after a character twist. Indeed the invariant space is Weil-stable, and an irreducible unramified representation has dimension one. Such supercuspidal factors produce no character-test divisor.

The assumed GL parameters have zero monodromy. We can therefore count the degree-one contributions of the support on the general spin side against their actual GL character slots. For the rank-one nonsplit residual factor the calculation in §3.3 gives either two such slots or none.

* **Split places.** All eight slots are detected. Every self-paired character has even multiplicity. The pairs (2) contribute even multiplicities to these characters. A residual supercuspidal transfer of degree at least four would have to contribute distinct self-paired characters once each, contradicting parity.
* **Inert unramified places.** All eight slots are unramified characters. There are only two unramified solutions of \(\lambda^2=\omega_v\). A residual transfer of degree at least four cannot fit.
* **The places \(3,7\).** Exactly six slots are detected. There is no self-paired character because \(\omega_v(-1)=-1\). A residual supercuspidal transfer of degree at least four could contribute no characters and would leave space for at most four.

Any external pair (2) with \(\deg\rho_i\ge2\) also costs at least four dimensions without contributing a character, so it is excluded everywhere. The resulting supports are toral.

### 3.3. The terminal nonsplit torus and its normalization

At a nonsplit place put \(D=E_v\) and let \(c\) denote its involution. The group \(\mathrm{GSpin}_2^\delta(k)=D^\times\) is anisotropic modulo its connected scalar center. In [HS Lemma 4.5(4)](https://arxiv.org/pdf/1110.6788#page=12) the two exchanged cocharacters are \(e_n^*\) and \(e_0^*-e_n^*\). Their sum is \(e_0^*\). The full inducing character therefore has coordinates
\[
 (\lambda_1,\lambda_2,\lambda_3,\zeta),\qquad
 \zeta:D^\times\longrightarrow\mathbf C^\times,\qquad
 \zeta|_{k^\times}=\omega_v .
\]
The terminal defining object is the two-dimensional induction of \(\zeta\). We give the character-test computation, including the argument of the Tate factor.

In the ambient \(D_5\) calculation for the test coordinate \(1\), the last two absolute coroots are
\[
 e_1^*-e_5^*,\qquad e_1^*+e_5^*-e_0^*.
\]
Their conjugate coroot map sends \(x\in D^\times\) to
\[
 e_1^*(N_{D/k}x)\,e_5^*(x^{-1})
             (e_0^*-e_5^*)((x^c)^{-1}).
 \tag{4}
\]
In the positive-radical convention its character is \((\eta\circ N_{D/k})\zeta^{-1}\). The other six characters are \(\eta\lambda_j^{-1},\eta\lambda_j/\omega_v\). In particular \(|Nx|_k^s=|x|_D^s\) supplies a single Tate variable over \(D\). The derived relative rank-one group for (4) is \(\operatorname{Res}_{D/k}\mathrm{SL}_2\).

[Keys–Shahidi, (2.4), (2.8)–(2.10) and Proposition 3.4](https://www.math.purdue.edu/~fshahidi/articles/Keys%20%26%20Shahidi%20%5B1988%2C%2023pp%5D---Artin%20L-functions%20and%20normalization%20of%20intertwining%20operators.pdf#page=9) give the induced coroot representation and the Tate factor over \(D\), with the Langlands induction constant. That constant depends on the extension and additive character and is independent of \(s\) and of the inducing character. Use compatible root coordinates and the trace additive character on \(D\).

For clarity, in the defining pair convention of [Girsch–Kurinczuk, §6](https://arxiv.org/pdf/2610.31615#page=32) the opposite radical \(\bar r_1=r_1^\vee\) is evaluated with test \(\eta^{-1}\). Applying [their Theorem 4.15(3)](https://arxiv.org/pdf/2610.31615#page=24) to the positive-radical term with test \(\eta^{-1}\) restores the character \((\eta\circ N)\zeta\). The six ordinary slots are then \(\lambda_j,\omega_v\lambda_j^{-1}\). The induction normalization removes the inverse Langlands constant in the local coefficient. Also \(\zeta^c=\zeta^{-1}\), since \(\zeta(x)\zeta(x^c)=\delta_v(Nx)=1\). The two conventions give the same terminal induction. We retain the exact dependence on \(s\) throughout. A comparison only up to an arbitrary holomorphic unit would lose the conductor information.

If \(\zeta\) is conjugation-invariant, Hilbert 90 and extension of characters from the norm subgroup give \(\zeta=\lambda\circ N\). The two slots are \(\lambda,\delta_v\lambda\). Otherwise the induction is irreducible and gives no character-test divisor. This proves the assertion about the terminal contribution used in §3.2.

At an inert unramified place eight unramified slots force the invariant case, with both slots unramified. Thus \(\zeta\) is unramified and determined by its restriction because \(D,k\) have a common uniformizer.

At \(3,7\), invariance would imply \(\lambda^2=\delta_v\) on \(k^\times\), which is impossible. Both terminal inductions are irreducible. After canceling the six determined character factors, compare the monomial slopes for the trivial test and a sufficiently ramified test \(\eta\). Write \(\eta_D=\eta\circ N\) and \(a_D\) for the conductor exponent. By the Tate epsilon formula the change in slope, with a common sign depending on the variable convention, is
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

At a split place the eight slots give an unordered collection of four pairs. A self-paired slot corrects the parity of any signed permutation. There is consequently one orbit under the even signed Weyl group. This argument also handles repeated characters.

At a nonsplit place the relative Weyl group permutes the three split pairs and conjugates \(\zeta\) exactly when the number of pair inversions is odd. This follows from the even-sign condition on four coordinates together with the exchange in HS Lemma 4.5. The six character slots at \(3,7\) determine the three pairs. At an inert unramified place first remove the two determined terminal slots, with multiplicity, to recover the three pairs. The terminal character there is invariant. At \(3,7\) there are two possible relative Weyl orbits, interchanged by reflection. In fact with no self-paired character, a signed permutation stabilizing the inducing list must change equally many entries in each direction within every two-character orbit, hence has even inversion parity.

The normalized principal series has a unique irreducible constituent generic for the fixed datum. This follows by exactness of twisted unipotent coinvariants and [Casselman–Shalika, Theorems 1.4 and 1.6 (Rodier)](https://numdam.org/item/CM_1980__41_2_207_0.pdf#page=5). Weyl-related inducing data have the same semisimplification, also at singular parameters, by continuation of induced distribution characters from the intertwining-regular locus. Thus there is at most one generic isomorphism class per orbit.

At the real place \(E\) is split. The comparison in AS Theorem 3.3 includes infinity. The defining representation of the split dual group \(\mathrm{GSO}_8(\mathbf C)\) is faithful, so the dual Weil parameter is trivial. It is tempered with connected centralizer and gives a singleton packet on the fixed real group by the real parametrization reviewed in [Kaletha, §2](https://arxiv.org/pdf/1204.0132#page=6). It is reflection-invariant.

Let \(z_V\) be the Clifford volume element of a rational orthogonal basis of the eight-space. This is a rational central element of \(G\) above \(-I\). Reflection sends it to \(-z_V\). The reflected and original local central characters on \(z_V\) therefore differ by the ratio \(\delta_v(-1)\). In particular the reflected representations are inequivalent at both \(3,7\).

For any two candidates let \(e_v\) be one where a local reflection is needed and zero elsewhere. Both full central characters are trivial on the rational element \(z_V\). Taking their quotient gives
\[
 1=\prod_v\delta_v(-1)^{e_v}=(-1)^{e_3+e_7}.
\]
Thus \(e_3=e_7\). One rational reflection suffices because its local action is already trivial on all the other isomorphism classes. Restricted tensor products determine the global isomorphism classes. Section 2 produced both, and the evaluation just made separates their full central characters. This proves the theorem.

## 5. An unconditional finite-image family

We now construct both GL inputs, prove the poles, and check every local hypothesis. Write \(\Gamma_K\) for the absolute Galois group of \(K\). Identify finite-order Hecke characters with Galois characters by reciprocity and use the same induction notation for the corresponding Weil representations.

### 5.1. A degree-six monomial representation

Let
\[
 K=\mathbf Q(\zeta_7)^+,\qquad
 \theta=\zeta_7+\zeta_7^{-1},\qquad m=(1+\sqrt{21})/2,\qquad L=EK.
\]
Then \(L/\mathbf Q\) is cyclic of degree six. We have
\[
 \theta^3+\theta^2-2\theta-1=0,\qquad m^2=m+5.
\]
Write \(\sigma(\theta)=\theta^2-2\) for a generator of \(\operatorname{Gal}(L/E)\), and use \(c\) for the involution of \(L/K\). Set
\[
 a=10+m+4\theta,\qquad b=a/\sigma a,\qquad
 \varepsilon_b=\text{the quadratic character of }L(\sqrt b)/L.
\]
The letter \(a\) here is independent of the descent coordinate in §2. The element \(a\) is totally positive since \(10+m>8\) in both embeddings of \(E\) and \(4\theta>-8\) in each real embedding of \(K\). For \(x=10+m\),
\[
 \begin{aligned}
 N_{L/E}(a)&=x^3-4x^2-32x+64=479+220m,\\
 N_{L/\mathbf Q}(a)&=479^2+479\cdot220-5\cdot220^2=92821=:q .
 \end{aligned}
\]
Trial division through \(304\) proves primality. Thus \((a)\) is one degree-one prime at \(q\), which splits completely in \(L\). The six residue values of \(a\) at this prime and its conjugates are as follows, with columns ordered by \(\sigma\).

| \(m\bmod q\) | \(\theta=61281\) | \(\theta=8941\) | \(\theta=22598\) |
|---:|---:|---:|---:|
| 33329 | 0 | 69103 | 30910 |
| 59493 | 26164 | 2446 | 57074 |

| Nonzero value | A square root modulo \(92821\) |
|---:|---:|
| 69103 | 44508 |
| 30910 | 29118 |
| 26164 | nonsquare |
| 2446 | 1181 |
| 57074 | 11349 |

The valuations of \(b\) on the first triple are a permutation of \(1,-1,0\). The three cubic conjugates of \(\varepsilon_b\) have distinct ramification signatures there, and their product is trivial by the norm-one identity. The \(c\)-conjugate triangle has disjoint ramification support over \(q\). Thus the full orbit has length six. Put
\[
 U=\operatorname{Ind}_{\Gamma_L}^{\Gamma_E}\varepsilon_b,\qquad
 R_6=\operatorname{Ind}_{\Gamma_E}^{\Gamma_F}U
     =\operatorname{Ind}_{\Gamma_L}^{\Gamma_F}\varepsilon_b.
\]
The orbit calculation proves irreducibility of both and \(U^c\not\simeq U\). The signed permutation model for \(U\) is orthogonal. Its determinant is trivial on \(\Gamma_L\) by the product identity and factors through a group of order three with values in \(\{\pm1\}\). Thus \(U\) is special orthogonal.

On the two transported three-planes in \(R_6\), take the orthogonal forms with opposite signs. An element outside \(\Gamma_E\) exchanges the planes and reverses the form, giving multiplier \(\delta\). Its determinant is \((-1)^3\det U(s^2)=-1\), hence \(\det R_6=\delta\).

### 5.2. Local checks on the three-planes

* At \(2\), the quadratic and cubic fields are unramified of degrees two and three. The displayed defining polynomials are irreducible modulo two. The element \(a\) is a unit there, with \(a\equiv\sigma a\bmod 4\), so \(b\equiv1\bmod4\). The polynomial \(X^2-X+(1-b)/4\) for \((1+\sqrt b)/2\) has separable reduction. This gives at most the unramified quadratic extension. That squareclass is fixed by the cubic automorphism, and the product of its three conjugates is one. Hence the class is trivial.
* At \(3\) the cubic is inert, and at \(7\) it is totally ramified, as seen from the irreducible polynomial modulo three and the Eisenstein polynomial \(X^3+7X^2+14X+7\) for \(\theta-2\) at seven. The local cubic degree remains three over \(E\). In odd residue characteristic the two-dimensional squareclass space over \(\mathbf F_2\) has a distinguished unit line and valuation quotient. The stabilizer of the line in \(\mathrm{GL}_2(\mathbf F_2)\) has order two. A cubic automorphism preserving that line must act trivially. Again \(N_{L/E}b=1\) makes the class trivial. If \(\kappa_v\) is a local cubic character from \(K/\mathbf Q\), the six characters of \(R_{6,v}\) are
  \[
     (1+\delta_v)(1+\kappa_v+\kappa_v^{-1})
  \]
  in representation-ring notation. These are three \(\delta_v\)-dual pairs.
* At \(q\), the first row of the table has one valuation-one entry and two square units. The ratios of successive entries therefore have quadratic characters \(1,\lambda,\lambda\) up to permutation, with \(\lambda\) ramified. On the other row exactly one unit is nonsquare, giving \(1,\lambda',\lambda'\) with \(\lambda'\) the nontrivial unramified quadratic character.
* At every other finite place the degree-six representation is unramified. Indeed \(L/\mathbf Q\) is unramified there and \(b\) is an odd-residue unit. At a split place each unramified special orthogonal three-plane has characters \(1,\lambda,\lambda^{-1}\). Combining the two planes gives a trivial slot and even multiplicity of every self-paired character. At an inert unramified place the full unramified restriction is a sum of six characters.
* At infinity total positivity gives the trivial representation on each plane.

### 5.3. A quartic ray character and degree-two induction

The ordinary class number of \(E\) is one. The Minkowski bound is \(\sqrt{21}/2<2.3\) and \(2\) is inert. A norm \(-1\) unit would solve \(x^2-21y^2=-4\), impossible modulo three. The smallest totally positive unit greater than one is \(u=(5+\sqrt{21})/2=2+m\), from the least positive \(y=1\) in the norm-one Pell equation \(x^2-21y^2=4\). Hence the units are generated by \(-1,u\).

Use the squarefree finite modulus consisting of the ramified primes over \(3,7\) and both primes over \(5\), ordered with \(m=0\) then \(m=1\) at five. Include no infinite places. The product of the four residue-unit groups has order \(2\cdot6\cdot4\cdot4=192\). The generator residues are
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

At \(3,7\), \(-21\) is a norm of \(\sqrt{21}\), so \(\delta_v(21)=\delta_v(-1)=-1\). The uniformizer values are among \(\mathrm i,-\mathrm i\), exchanged by conjugation. In particular \(\xi^c\ne\xi\). The representations
\[
 R_2=\operatorname{Ind}_{\Gamma_E}^{\Gamma_F}\xi,\qquad
 R=R_6\oplus R_2
\]
therefore have the desired irreducible degree-two block and multiplicity-free total support.

The two induced lines have the hyperbolic cross pairing of multiplier \(\xi|_{C_F}=\delta\). On \(h\in\Gamma_E\) its multiplier is \(\xi(h)\xi^c(h)=1\), and on \(s\notin\Gamma_E\) it is \(\xi(s^2)=\delta(s)\) by transfer. Thus \(\det R_2=\delta\cdot\delta=1\). At a split finite place the two characters are inverse to one another, so every self-paired multiplicity contributed by this block is even. At all inert unramified places this block is unramified. The ramified places have exactly the irreducible inductions required in §1. Infinity is trivial.

### 5.4. Passage to GL and the pole conditions

Apply cyclic automorphic induction to \(\varepsilon_b\) from \(L/\mathbf Q\) and \(\xi\) from \(E/\mathbf Q\). [Henniart, Théorèmes 3–5 and §§2.6–2.7](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=6) give the unitary inductions and the cuspidality criterion. The full character orbits have sizes six and two. Théorème 5 gives local induction at every finite place. Théorèmes 3–4 and complete splitting at infinity give the indicated real parameters. These finite-image inputs have \(N=0\) everywhere at the finite places.

For each block \(R_j\), the space of invariants of \(\operatorname{Sym}^2R_j\otimes\delta^{-1}\) has dimension one by the exhibited form and Schur's lemma. The partial GL twisted symmetric-square product equals the corresponding finite-image Artin product outside the exceptional set. By Brauer induction the pole order at one of a finite-image Artin representation is its trivial multiplicity. Indeed linearity of the order, induction of Artin factors, nonvanishing of nontrivial Hecke factors at one and Frobenius reciprocity give the assertion on the induced characters. Removed Euler factors are regular and nonzero at one by finiteness of the image. This proves both simple poles without a general Artin holomorphy hypothesis. All assumptions of §1 are now verified.

### 5.5. The transfer forces the connected scalar character

Suppose a competing generic cusp has the same weak transfer and scalar character \(\omega'\). A possible common real norm twist is zero by the fixed unitary GL normalization, or directly by the determinant identity \((\omega')^4\delta=\omega_\tau\). By [AS Theorem 5.11(b)](https://arxiv.org/pdf/1101.3467#page=25) the blocks are individually essentially self-dual with the corresponding symmetric-square poles. Comparing the two self-dualities, \(\eta=\omega'/\delta\) self-twists both blocks. The degree-two determinant implies \(\eta^2=1\). Over \(E\), twisting permutes the two determinant-one degree-three constituents \(U,U^c\). One may see this directly by Chebotarev on the finite-image representations now that \(\eta\) is quadratic. Hence \(\eta_E^3=1\) for \(\eta_E=\eta\circ N_{E/F}\). Thus \(\eta_E=1\) and \(\omega'\) is either \(\delta\) or \(1\).

The untwisted alternative would require an invariant line in \(\operatorname{Sym}^2R_2\) by the same Artin pole calculation. But the irreducible determinant-one \(R_2\) already has its unique invariant bilinear form in the alternating square. Therefore \(\omega'=\delta\).

For infinitely many examples replace \(\xi\) by \(\xi(\chi_\ell\circ N_{E/F})\), with \(\chi_\ell\) the quadratic character of prime conductor \(\ell\equiv1\bmod84\) away from the existing bad set. Such primes split in \(E\). The base-changed twist restricts trivially to \(C_F\), preserves the two conductor-one conditions and is trivial at infinity. At the new split prime it preserves the inverse-pair condition. New ramification distinguishes the degree-two blocks. The preceding scalar-character argument applies to each variation.

## 6. One defining extension and two orientations

On restriction to \(H=\Gamma_E\), the four constituents are
\[
 U,\quad U^c,\quad \xi,\quad \xi^c .
\]
They form two noninvariant orbits. Each orbit determines a unique irreducible induction. Thus there is one defining \(\mathrm{GL}_8\) extension class, and \(R\delta\simeq R\) as linear representations.

Fix the multiplier and the symmetric form. The two irreducible blocks are inequivalent and individually orthogonal with that multiplier, so all such forms are equivalent by independent scalar rescalings. The \(\mathrm{GO}_8\)-centralizer acts by scalars \(x,y\) with \(x^2=y^2\). Its determinant is \(x^6y^2=(x^2)^4\), so every centralizer element has positive orientation, meaning \(\det/\operatorname{sim}^4=1\). The full orthogonal similitude conjugacy class consequently splits into exactly two \(\mathrm{GSO}_8\)-classes.

In the displayed restriction coordinates the matrix
\[
 J=\operatorname{diag}(I_3,-I_3,\mathrm i,-\mathrm i)
\]
preserves the two orthogonal forms and the cross pairing. It has determinant \(-1\), commutes with \(R(H)\) and changes sign on the off-diagonal maps exchanging each pair of constituents. Thus \(JR(g)J^{-1}=\delta(g)R(g)\). The discriminant twist exchanges the two oriented extension classes. On restriction an orientation-reversing centralizer already exists, for instance minus the identity on \(U\) and plus the identity on the other three constituents.

This parameter calculation and the automorphic theorem both give two classes modulo connected conjugation or isomorphism and one orbit after the rational reflection. The calculations do not label an individual automorphic class by an independently normalized enhanced local packet.

## 7. Why a square half-spin companion cannot provide this descent

This section applies more generally to a quadratic field extension \(E/F\) of number fields with involution \(c\), say \(E=F(\sqrt d)\), and an arbitrary nonsquare Hecke multiplier \(\omega\). The vector node of \(D_4\) is denoted \(a\) and the exchanged half-spin nodes \(b,c\), with \(c\) also denoting conjugation when acting on field elements. We discuss the central characters and representations required by a proposed comparison. No automorphic base change for general spin groups is assumed.

### 7.1. The ambient center

Let \(S=\mathrm{Spin}_8^\delta\). The center has three nonidentity geometric elements \(z_i\), indexed by the kernels of the eight-dimensional representations. Embed each \(z_i\) in three torus coordinates with \(+1\) at \(i\) and \(-1\) at the other two. The construction of [Chenevier–Gan, §6.4, (6.14)–(6.15)](https://arxiv.org/pdf/2510.21169#page=27) is equivariant for simultaneous permutation of the coordinates and nodes. Descent under the involution fixing \(a\) gives
\[
 T=(\mathbf G_m\times\operatorname{Res}_{E/F}\mathbf G_m\times S)/Z(S).
\]
The scalar embedding for \(G_a=\mathrm{GSpin}_8^\delta\) is \(t\mapsto(1,t,t)\). The two characters \(t_at_b/t_c,t_at_c/t_b\) form a basis for the descended quotient lattice and give \(T/G_a=\operatorname{Res}_{E/F}\mathbf G_m\). On the center the quotient map is
\[
 p(a,x)=ax/\bar x,\qquad
 Z_{G_a}=\{(\epsilon,x):\epsilon=\pm1,\ \bar x=\epsilon x\}.
\]
For instance \((-1,\sqrt d)\) has square \((1,d)\) and Clifford norm \(d\).

The image of the central map over the field or a completion consists of elements of square norm, by Hilbert 90. The Borel torus of \(G_a\) is an extension of \(\mathbf G_m\) by the simply connected derived Borel torus, which is quasi-trivial because the simple coroots are permuted. Vanishing of its first cohomology gives quotient surjectivity on rational and local points, with integral surjectivity at good places. The local-global principle for squares now gives
\[
 T(F)\cap Z_T(\mathbf A)G_a(\mathbf A)=Z_T(F)G_a(F).
\]
In fact a rational quotient value in the adelic central image has rational square norm and hence lifts to the rational center.

On idèle classes this also proves
\[
 Z_{G_a}(F)\backslash Z_{G_a}(\mathbf A)
   \simeq\ker\big(C_F\times C_E\xrightarrow{p}C_E\big).
\]
Projection onto the first coordinate of the kernel gives \(C_F[2]\), with scalar kernel \(C_F\). To see surjectivity, a class of order dividing two is represented by an idèle of signs. Indeed if an idèle has rational square, that square is a local square everywhere and therefore a global square. After dividing by its rational square root one obtains the signs, modulo diagonal rational sign. Lift each local sign by taking \(x=1\) or \(\sqrt d\) as appropriate. The scalar kernel uses \(C_E^{\langle c\rangle}=C_F\), by Hilbert 90 for \(E^\times\).

Moreover \(p(C_F\times C_E)=N^{-1}(C_F^2)\). If \(Ny=a^2\) in \(C_F\), divide \(y\) by the embedded \(a\). A representative of the resulting norm-one class has principal norm, which is a rational norm by the quadratic Hasse norm theorem. Correcting by a rational element reduces to norm one on idèles, then Hilbert 90 gives \(x/\bar x\). Consequently
\[
 T(\mathbf A)/T(F)Z_T(\mathbf A)G_a(\mathbf A)
 \simeq NC_E/C_F^2.
\]

These subgroups are closed, as follows from compactness of the norm-one idèle class groups and the ordinary real norm coordinate. After separating any real norm power, extend a given full central character to \((\alpha,\beta)\) on \(C_F\times C_E\) by Pontryagin duality. Equivalently extend its scalar character \(\omega\) first to \(\beta\) on \(C_E\), then extend the residual character of \(C_F[2]\) to \(\alpha\). On the splitting field the three coordinates become
\[
 (\alpha\circ N,\beta,\beta^c),\qquad \beta|_{C_F}=\omega .
\]
The two half-spin companion multipliers accordingly satisfy
\[
 \omega_b=(\alpha\circ N)\beta^c,\qquad
 \omega_c=(\alpha\circ N)\beta,\qquad
 \boxed{\omega_b|_{C_F}=\omega_c|_{C_F}=\alpha^2\omega}.
 \tag{7}
\]
Changing the extension by a character \(\gamma\circ p\) changes the two multipliers by \((\gamma^c)^2,\gamma^2\), respectively. Restricting a square root of either multiplier to \(C_F\) and dividing by \(\alpha\) would give a square root of \(\omega\). Thus both companions are necessarily nonsquare. In §5 the vector multiplier becomes trivial over \(E\), which is compatible with this obstruction.

### 7.2. Tensor induction and the nonidentity component

There is a version independent of any ambient automorphic extension. Let \(H\triangleleft\mathcal L\) have index two, \(s\notin H\), and \(R:\mathcal L\to\mathrm{GO}_8(\mathbf C)\) have multiplier \(\omega\) and component character \(\mathcal L/H\). Use the natural identification of the latter with \(\{\pm1\}\). Suppose \(B:H\to\mathrm{GSO}_8\) is a genuine linear lift of a projective half-spin action of \(R|_H\), identified **in the projective orthogonal similitude group for the prescribed forms**. Write \(\Omega=\operatorname{sim}B\).

Let \(\rho_a\) be the vector representation of \(\mathrm{Spin}_8\), and \(\vartheta\) the involution implemented on the vector space by an orthogonal reflection \(A\). Identify the half-spin spaces isometrically so that \(S_c=S_b\circ\vartheta\). The tensor action \(S_b\otimes S_c\), extended by swap on \(\vartheta\), kills \(z_a\) and descends to \(\mathrm O_8\). The vector scalar \(-I_8\) acts as \(-I_{64}\) since the two half-spin central signs over that scalar are opposite. We can therefore extend by scalar multiplication to a representation \(D\) of \(\mathrm{GO}_8\) with \(\operatorname{sim}D=\operatorname{sim}\).

Write \(R(s)=\lambda\rho_a(g)A\). Use tensor induction in the convention
\[
 \begin{aligned}
 \operatorname{As}(B)(h)&=B(h)\otimes B(shs^{-1}),\\
 \operatorname{As}(B)(s)(v\otimes w)&=w\otimes B(s^2)v .
 \end{aligned}
\]
Conjugating by \(I\otimes S_b(g)^{-1}\) identifies the projective actions of \(\operatorname{As}(B)\) and \(D\circ R\) on \(H\). On \(s\) the new operator is
\[
 (S_b(g)\otimes S_b(g)^{-1}B(s^2))\operatorname{swap}
 \ \sim_{\rm proj}\
 (S_b(g)\otimes S_c(g))\operatorname{swap}
\]
because \(B(s^2)\) is projectively \(S_b(g\vartheta(g))\). The two genuine representations after this isometry differ by a scalar character \(\alpha\) of \(\mathcal L\). Their product-form multipliers on \(h\) and \(s\) give respectively \(\Omega(h)\Omega(shs^{-1})\) and \(\Omega(s^2)\) on the tensor-induction side. Hence
\[
 \boxed{\Omega\circ\operatorname{Ver}_{\mathcal L/H}=\alpha^2\omega}.
 \tag{8}
\]
Here \(\operatorname{Ver}\) is transfer from \(\mathcal L^{\rm ab}\) to \(H^{\rm ab}\). With class-field-compatible groups it corresponds to the inclusion of idèle classes \(C_F\to C_E\). The calculation on \(s\) rules out an unnoticed discriminant character in (8).

For the finite-image example one can lift the projective half-spin action on the absolute Galois group of \(E\). Choose lifts of its finite image in the half-spin orthogonal group. Their scalar defect takes values in \(\{\pm1\}\). Include these scalars in the roots of unity with **trivial** action and use [Tate vanishing, recorded by Patrikis, Theorem 2.1.1](https://arxiv.org/pdf/1207.6724#page=19), to correct the defect by a continuous scalar cochain. Its image is finite by compactness. The lift may use a larger finite quotient. Neither this lifting nor (8) assumes automorphy of the half-spin systems.

### 7.3. Why projective linear equivalence alone fails

Let \(M=\mathbf Q(\sqrt[4]2,\mathrm i)\) and now take \(E=\mathbf Q(\sqrt2)\). The dihedral group \(\operatorname{Gal}(M/\mathbf Q)\) has the index-two Klein subgroup \(\langle r,r'\rangle=\operatorname{Gal}(M/E)\). Here \(r\) is complex conjugation and \(r'=srs^{-1}\), with \(s\) the involution sending \(\sqrt[4]2\) to \(\mathrm i\sqrt[4]2\) and \(\mathrm i\) to \(-\mathrm i\).

In eight hyperbolic coordinates set \(R(r)=\operatorname{diag}(I_4,-I_4)\) and let \(R(s)\) exchange \(e_1,f_1\) and fix the other coordinates. The two diagonal involutions \(R(r),R(r')\) commute, so these formulas define the representation. Its multiplier is \(-1\) at complex conjugation, hence nonsquare. Its component character cuts out \(E\).

In the even exterior-power model for one half-spin space, with even subsets \(J\subset\{1,2,3,4\}\), choose
\[
 B(r)_J=\mathrm i^{|J|},\qquad
 B(r')_J=(-1)^{\mathbf1_{1\in J}}\mathrm i^{|J|}.
\]
These are the projective half-spin weights obtained by normalizing the first hyperbolic coordinates to \((\mathrm i,\mathrm i,\mathrm i,\mathrm i)\) and \((-\mathrm i,\mathrm i,\mathrm i,\mathrm i)\), dropping the common half-determinant scalars. Both operators square to one and commute. The spin pairing pairs complementary subsets. The following values follow by enumerating the eight even subsets.

| Element | Trace | Determinant | Spin-form multiplier | Dot-product multiplier |
|---|---:|---:|---:|---:|
| \(r\) | \(-4\) | \(1\) | \(1\) | \(1\) |
| \(r'\) | \(0\) | \(1\) | \(-1\) | \(1\) |
| \(rr'\) | \(0\) | \(1\) | \(-1\) | \(1\) |

Over \(\mathbf C\) change basis to identify the dot product with the reference symmetric form. This produces a \(\mathrm{PGL}\)-equivalent realization with trivial multiplier. Its identification does not preserve the prescribed projective orthogonal similitude class. Thus the qualification in (8) is necessary.

### 7.4. Proper connected images in the irreducible case

Suppose \(R\) in §7.2 is completely reducible on restriction to \(H\), irreducible on \(\mathcal L\), and the Zariski closure \(P\) of \(\mathbf P R(H)\) is connected. If \(\omega\) is nonsquare as a character of \(\mathcal L\), then
\[
 P=\mathrm{PSO}_8,\qquad
 \overline{\mathbf P R(\mathcal L)}^{\,\mathrm{Zar}}=\mathrm{PGO}_8 .
\]

If restriction is reducible, index-two Clifford theory gives two inequivalent irreducible four-planes exchanged by \(s\). Indeed a stable irreducible type extends by rescaling an intertwiner to satisfy the square relation, and the quotient is cyclic. In the isotropically paired case the off-diagonal similitude equation gives \(\det R(s)=\omega(s)^4\). In the nondegenerate case \(\det(R(h)|_W)/\omega(h)^2\) is a regular sign-valued function of the projective image on either plane \(W\). It equals one by connectedness. The off-diagonal determinant then gives \(\det R(s)=\det(R(s^2)|_W)=\omega(s)^4\). Either conclusion contradicts the negative component.

For irreducible restriction the connected group \(P\) is semisimple. The unipotent radical acts trivially by irreducibility, and the connected center acts by scalars upstairs. The simply connected cover acts on the eight-space through its lift to \(\mathrm{SO}_8\). Each simple Lie algebra has dimension at most \(28\). For clarity, the small-module calculation below uses the Weyl dimension product
\[
 \dim V_\lambda=\prod_{\alpha>0}
 \frac{\langle\lambda+\rho,\alpha^\vee\rangle}
      {\langle\rho,\alpha^\vee\rangle}.
\]
Only nontrivial dimensions dividing eight can occur. Each highest-weight coefficient is at most seven by the corresponding simple-root factor, and the product is increasing in each coefficient. Evaluating on that finite range gives the table, up to diagram automorphisms.

| Type | Relevant highest weights and dimensions |
|---|---|
| \(A_1\) | \(1,3,7\) times the fundamental weight, dimensions \(2,4,8\) |
| \(A_2\) | adjoint, \(8\) |
| \(A_3\) | natural and dual, \(4\) |
| \(C_2\) | natural, \(4\) |
| \(B_3\) | spin, \(8\) |
| \(D_4\) | vector and two half-spin modules, \(8\) |
| \(A_4,C_3,G_2\) | none |

The odd symmetric powers of the \(A_1\) standard module are alternating, as is \(2\otimes2\otimes2\). The \(A_3\) natural and dual are nonselfdual. The proper orthogonal possibilities are the \(B_3\) spin, the adjoint \(A_2\) and \(2\otimes4\) with symplectic factors of types \(A_1\times C_2\) or \(A_1\times A_1\).

A projectively module-preserving automorphism of the simply connected cover preserves the module linearly, since the cover has no characters. For \(B_3\) and the tensor cases these automorphisms are inner, as the only possible factor exchange changes the two \(A_1\) weights \((1,3)\). The remaining linear centralizer is scalar, so the normalizer preserves orientation. For \(A_2\), negative transpose on \(\mathfrak{sl}_3\) preserves the trace form and has eigenvalue multiplicities three and five, hence determinant \(-1\). But the full projective normalizer \(\mathrm{PGL}_3\rtimes C_2\) lifts to \(\mathrm O_8\) by the adjoint action and negative transpose. Composing with this lift shows \(R\) differs from an orthogonal representation by a scalar character, contradicting nonsquareness. Only the full image remains.

## 8. Scope and reproducibility

The two-class theorem uses the pole hypotheses for the abstract GL inputs. In the explicit family the character arithmetic, cyclic automorphic induction and the Artin pole calculation establish those hypotheses. The other inputs are the published descent and transfer results, the character-test local coefficients, the residual supercuspidal transfer description, Whittaker heredity and the real tempered correspondence cited above. The proof only separates rational primes over \(\mathbf Q\) and uses the particular local dimension and parity restrictions of §1. It gives no classification for arbitrary quadratic \(\mathrm{GSpin}_8\) transfers or for unrelated enhancements.

The accompanying standalone Python script `check_quadratic_gspin8.py` uses only the standard library. Run `python3 -I -B check_quadratic_gspin8.py`. It checks the norm and prime, both residue rows, the local squareclass triples, the ray group and character, the two ramified local signs, the reflection indices, the matrix \(J\), the projective linear counterexample and the Weyl dimension table. It verifies finite data only. The analytic and representation-theoretic arguments are in the text.
