# Conditional standard reciprocity for split \(G_2\) over number fields

## Abstract

Let \(F\) be a number field of arbitrary signature. We establish a conditional correspondence between geometric \(G_2\)-valued Galois representations with absolutely irreducible seven-dimensional standard representation and globally generic cuspidal representations of split \(G_2\) with algebraic cuspidal standard transfer to \(\mathrm{GL}_7\).

The argument combines Hundley–Liu descent, the global exceptional theta kernel, normalized constant terms, the classification of automorphic representations of symplectic groups, and local exceptional theta correspondence. It includes a cuspidality argument independent of the signature of \(F\), finite-place comparison retaining monodromy, and archimedean comparison at integral infinitesimal characters, including singular characters.

The arithmetic input is classical \(\mathrm{GL}_7\) reciprocity in the precise form stated below. The result concerns the generic, irreducible-standard locus.

## 1. Statement and hypotheses

Let \(G\) be the split group of type \(G_2\) over \(F\). Fix an isomorphism
\[
\iota:\overline{\mathbf Q}_\ell\xrightarrow{\sim}\mathbf C
\]
and write
\[
r_7:G_2(\mathbf C)\longrightarrow
\mathrm{SO}_7(\mathbf C)\longrightarrow\mathrm{GL}_7(\mathbf C)
\]
for the irreducible standard representation.

We use geometric Frobenius, normalized Satake parameters, normalized parabolic induction and the corresponding normalization of local Langlands throughout. Write \(\mathbf A=\mathbf A_F\) and \([D]=D(F)\backslash D(\mathbf A)\) for an algebraic group \(D\).

### 1.1. Arithmetic input

Assume the following classical meaning of the degree-seven reciprocity interfaces.

**(GL7)** Absolutely irreducible geometric seven-dimensional \(\ell\)-adic representations correspond to \(L\)-algebraic cuspidal representations of \(\mathrm{GL}_7(\mathbf A)\), with the following properties in the range under consideration.

1. Unramified Frobenius and Satake classes agree almost everywhere.
2. The correspondence respects duals and the normalization of central characters.
3. At every finite place, including those above \(\ell\), the normalized local Langlands parameter agrees with the Frobenius-semisimplified Weil–Deligne representation, retaining monodromy. At places above \(\ell\), use the potentially semistable comparison functor.
4. The weight-zero algebraic partners under consideration have integral archimedean infinitesimal characters.

The corresponding pinned formal interfaces are [the global result](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L22460-L22476), [the local comparison statement](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L19504-L19517), [the local comparison definitions](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L8477-L8487) and [the Weil–Deligne dictionary](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23206-L23216).

These are hypotheses about the classical interpretation of the formal results. Verification of the formal development is a separate question.

### 1.2. Automorphic inputs

We use the following two established bodies of results, recording their precise roles.

**(K)** The global minimal representation of split adjoint \(E_7\) has the automorphic realization specified in Savin’s Appendix A.8 to Harris–Khare–Thorne, with the local smooth minimal representations of A.3–A.4, uniform moderate growth, equivariance, and the stated continuous rank-one Fourier coefficient functionals. See [Appendix A.3–A.9](https://arxiv.org/pdf/1909.05933#page=24) and [Gan–Savin, §5.1](https://arxiv.org/pdf/1904.06000#page=9).

**(A)** Arthur’s classification for split symplectic groups is used with its local packet construction, global multiplicity formula, and localization of global parameters, including the extended local parameters occurring in the absence of a finite-place Ramanujan assumption. The relevant statements are Arthur’s Theorems 1.5.1–1.5.2 and the local Langlands classification in Theorem 2.2.1.

For the status of the foundational inputs to that classification, see [Atobe–Gan–Ichino–Kaletha–Mínguez–Shin, introduction](https://arxiv.org/pdf/2410.13504#page=5) and the subsequent [weighted fundamental lemma work, §1.14](https://arxiv.org/pdf/2611.26750#page=15). We specify **(A)** as a named input so that the theorem may be read independently of the publication status of those foundational works.

### Theorem 1

Under **(GL7)**, **(K)** and **(A)**, there is a bijection between

\[
\boxed{
\begin{gathered}
\rho:\Gamma_F\longrightarrow G_2(\overline{\mathbf Q}_\ell)
\text{ continuous},\\
r_7\rho\text{ geometric and absolutely irreducible}
\end{gathered}}
\Big/G_2(\overline{\mathbf Q}_\ell)
\]

and

\[
\boxed{
\begin{gathered}
\sigma\text{ globally generic cuspidal on }G(\mathbf A),\\
\sigma\text{ admitting an }L\text{-algebraic cuspidal}\\
\text{weak standard transfer }\Pi\text{ to }\mathrm{GL}_7(\mathbf A)
\end{gathered}}
\Big/\simeq .
\]

The corresponding representations satisfy
\[
r_7\circ\phi_{\sigma_v}\simeq\operatorname{rec}_v(\Pi_v)
\qquad\text{for every place }v.
\tag{1}
\]

In particular, at every finite place,
\[
r_7\circ\phi_{\sigma_v}
\simeq
\iota\,\mathrm{WD}\bigl((r_7\rho)|_{\Gamma_{F_v}}\bigr)^{F\text{-ss}}.
\tag{2}
\]

The finite-place comparison includes ramified places, residue characteristic \(3\), and places above \(\ell\). The archimedean comparison includes regular and singular integral infinitesimal characters.

The theorem determines a generic representation up to isomorphism. It makes no assertion concerning arbitrary global packet members or automorphic multiplicities.

---

## 2. Weak standard reciprocity

### Lemma 2.1

Let \(\rho\) be as in Theorem 1 and let \(\Pi\) be the partner of \(R=r_7\rho\) under **(GL7)**. Then \(\Pi\) admits a globally generic cuspidal descent to split \(G_2\).

**Proof.** Since \(R\) is orthogonal of determinant one, almost-everywhere comparison and strong multiplicity one give
\[
\Pi^\vee\simeq\Pi,\qquad \omega_\Pi=1.
\]
In particular, \(\Pi\) is unitary.

For the seven-dimensional \(G_2\)-module \(V\) one has
\[
\wedge^3V\simeq V\oplus\operatorname{Sym}^2V.
\tag{3}
\]
Consequently
\[
L^S(s,\Pi,\wedge^3)
=
L^S(s,\Pi)L^S(s,\Pi,\operatorname{Sym}^2)
\]
for a sufficiently large finite set \(S\).

The Rankin–Selberg function \(L^S(s,\Pi\times\Pi)\) has a pole at \(1\). Its exterior-square factor is holomorphic there in odd degree by [Belt, Theorem 6.2](https://arxiv.org/pdf/1108.2200#page=45). Its symmetric-square factor therefore has a pole at \(1\). The standard factor \(L^S(s,\Pi)\) is nonzero at \(1\).

Thus \(L^S(s,\Pi,\wedge^3)\) has a pole at \(1\). This is the representation-theoretic calculation of [Harris–Khare–Thorne, equation (8)](https://arxiv.org/pdf/1909.05933#page=17).

The second condition of [Hundley–Liu, Theorem 1.0.2](https://ems.press/content/serial-article-files/32966?nt=1#page=5), namely membership of the almost-everywhere Satake parameters in the image of \(r_7\), follows directly from \(R\).

Their theorem gives the required globally generic cuspidal descent. ∎

### Lemma 2.2

Let \(\sigma\) be in the automorphic range of Theorem 1. The absolutely irreducible geometric representation \(R\) attached to its weak standard transfer \(\Pi\) admits a factorization through \(G_2\), unique up to \(G_2\)-conjugacy.

**Proof.** The unramified Satake polynomials of \(\Pi\) have \(G_2\)-type almost everywhere. Chebotarev density and continuity give determinant one, self-duality, and the character identity
\[
\operatorname{tr}(\wedge^3R)=
\operatorname{tr}(R)+\operatorname{tr}(\operatorname{Sym}^2R)
\]
on the whole Galois group.

Absolute irreducibility and odd dimension provide a nondegenerate invariant symmetric form. The Zariski closure of the image is reductive. Indeed, the fixed space of its connected unipotent radical is nonzero and stable under the entire closure, hence is the whole representation. The tensor constructions in question are consequently semisimple.

[Chenevier, Proposition 4.4 and Theorem 4.5](https://arxiv.org/pdf/1606.02991#page=27) now give a unique \(G_2\)-subgroup of \(\mathrm{SO}_7\) containing the image. Conjugating it to the standard subgroup gives the desired factorization.

We will also use [Griess, Theorem 1](https://doi.org/10.1007/BF01884298), which establishes strong control of fusion of subsets of \(G_2(\mathbf C)\) in \(\mathrm{GL}_7(\mathbf C)\). In particular, two homomorphisms into \(G_2\) with simultaneously conjugate standard realizations are \(G_2\)-conjugate. This applies to the image of an entire Weil–Deligne homomorphism as well as to an individual Satake element. ∎

These two lemmas recover the weak correspondence in the [earlier split \(G_2\) note](https://github.com/jawest/langlands-atg/blob/4155017/research/reductive-reciprocity/split-g2.md). The following sections prove the stronger local and uniqueness assertions.

---

## 3. Global exceptional theta nonvanishing

Write
\[
H_6=\mathrm{PGSp}_6,\qquad S_6=\mathrm{Sp}_6.
\]
Use the split dual pair \(G\times H_6\subset E_7\) with \(E_7\) adjoint, and let \(\mathcal V\) denote its global minimal representation.

For \(f\in\mathcal V\) and \(h\in\sigma^\vee\), define
\[
T(f,h)(g)=
\int_{[G]}\theta(f)(x,g)h(x)\,dx.
\tag{4}
\]

The rapid decay of \(h\) and uniform moderate growth of the kernel imply absolute convergence.

### Proposition 3.1

Some integral (4) has nonzero global Whittaker coefficient on \(H_6\).

**Proof.** We give the unfolding carefully because the rational quotient in its middle step is needed.

In the notation of [Savin, Appendix A.6–A.10](https://arxiv.org/pdf/1909.05933#page=25), temporarily write
\[
V=U_0,\qquad H=U'_0,\qquad Q=V/H\simeq U_3.
\]
Here \(V\) is the maximal unipotent of \(G\) stabilizing the indicated flag, and \(H\) is the stabilizer of the triple
\[
A_0=(s_1,t_2,t_3).
\]
Identify \(Q\) with the upper unipotent \(U_3\) by the rule \(q^{-1}A_0=vA_0\), where \(v\) lifts the corresponding element of \(Q\). Let \(\chi\) be the resulting generic character of \(V\), trivial on \(H\).

Choose \(h\) with nonzero \(\chi\)-Whittaker coefficient. The adjoint split group \(G\) has a single Whittaker datum.

Integration along the Siegel radical \([N_3]\) selects the rational rank-one fiber \(\omega(F)\) in the Albert algebra. The part \(x=0\) contributes zero, since the normal subgroup \(a=0\) of \(U_3\) fixes the triple while the character is nontrivial on its \(b\)-coordinate. The open part is the single rational orbit of \(A_0\), with stabilizer \(H(F)\), by the explicit orbit calculation in A.7.

Set
\[
B(g)=f(g^{-1}A_0),\qquad
h_H(g)=\int_{[H]}h(ug)\,du.
\]
Unfolding this rational orbit and integrating over \([H]\) gives
\[
c_{A_0}
\int_{[Q]}\overline{\chi(q)}
\int_{H(\mathbf A)\backslash G(\mathbf A)}
 B(q^{-1}g)h_H(g)\,dg\,dq.
\tag{5}
\]
Here and below, a \(Q\)-variable in \(B\) may be represented by any lift to \(V\).

The function \(h_H\) is left \(V(F)\)-invariant. Disintegrate the inner quotient in (5) over
\[
H(\mathbf A)V(F)\backslash G(\mathbf A).
\]
The integrand on this intermediate quotient contains the rational sum
\[
\sum_{\gamma\in Q(F)}B(q^{-1}\gamma g).
\]
Unfold that sum against \([Q]\) by putting \(y=q^{-1}\gamma\). This gives
\[
c_{A_0}
\int_{H(\mathbf A)V(F)\backslash G(\mathbf A)}
\widetilde B(g)h_H(g)\,dg,
\qquad
\widetilde B(g)=\int_{Q(\mathbf A)}B(yg)\chi(y)\,dy.
\tag{6}
\]
Since \(\widetilde B(vg)=\overline{\chi(v)}\widetilde B(g)\), integration over the remaining compact quotient gives
\[
c_{A_0}
\int_{V(\mathbf A)\backslash G(\mathbf A)}
\widetilde B(g)W_{h,\chi}(g)\,dg.
\tag{7}
\]

The rational sum and intermediate quotient in (6) justify the compressed unfolding in [A.9, pp. 28–29](https://arxiv.org/pdf/1909.05933#page=28).

For convergence, choose compact representatives for the unipotent quotients and a Siegel set for \([G]\) with finite components in a compact set. Fixed finite level confines the Fourier indices to a fractional lattice. Archimedean integration by parts gives arbitrarily rapid decay in the Fourier index with polynomial growth in the remaining variable. The cusp form absorbs that growth. This justifies the sums and disintegrations above.

At a good finite place the spherical Whittaker support condition on the torus of A.10 is
\[
\operatorname{ord}_v(\lambda_2)
\geq\operatorname{ord}_v(\lambda_3)\geq0.
\]
Integral support of the spherical cone vector forces both valuations to be nonpositive. Hence
\[
\operatorname{supp}\widetilde B_v
\subset V(F_v)G(\mathcal O_v).
\]
At the identity, \(u^{-1}A_0\) is integral precisely when \(u\bmod H\) is integral. Its \((3,3)\)-entry is \(1\), so each such matrix is primitive. Normalize the spherical vector to have value one on primitive integral rank-one matrices and normalize \(Q(\mathcal O_v)\) to have volume one. Then
\[
\widetilde B_v(1)=1.
\]
For general good local fields use [Savin, Lemma A.10](https://arxiv.org/pdf/1909.05933#page=29) for support and the normalized orbital integral. [Savin–Woodbury, Theorem 6.1](https://www.math.columbia.edu/~woodbury/research/orbits_final.pdf#page=11) independently gives the spherical formula over $\mathbf Q_p$ with the corrected endpoint.

Include in the exceptional set each place where the chosen rational point is nonintegral in the cone coordinates. At the remaining finitely many places, including every infinite place, [Savin, Theorem A.4](https://arxiv.org/pdf/1909.05933#page=25) permits arbitrary compactly supported smooth test functions on the cone. In a chart of the open orbit, restriction and integration along the \(Q\)-fibers give test functions supported near any desired point of \(V\backslash G\). Choose these near a point where \(W_{h,\chi}\) is nonzero. The integral (7) is then nonzero.

This verifies the nonvanishing assertion of A.9 for every number field. ∎

The global-field hypothesis of Appendix A.8–A.9 is important. The separate totally real cuspidality criterion in Harris–Khare–Thorne, Theorem 1.7(ii), is not used.

---

## 4. The archimedean kernel and its centers

### Lemma 4.1 — The Joseph action on the actual cone model

At a complex place, the local minimal representation in **(K)** is annihilated by the Joseph ideal in each factor of
\[
\mathfrak e_{7,\mathbf R}\otimes_{\mathbf R}\mathbf C
\simeq \mathfrak e_7(\mathbf C)\oplus\mathfrak e_7(\mathbf C),
\]
where \(\mathfrak e_{7,\mathbf R}\) denotes the complex Lie algebra considered as real.

**Proof.** Let \(\mathfrak e=\mathfrak e_7(\mathbf C)\), and let \(\mathfrak n\) be the abelian radical of the Albert parabolic. Savin’s actual local model satisfies
\[
C_c^\infty(\Omega)\subset\mathcal V_v^\infty
\subset C^\infty(\Omega),
\]
where \(\Omega\) is the nonzero rank-one Albert cone.

Write the complex additive character as
\[
\psi(z)=
\exp\bigl(2\pi i\,\operatorname{Tr}_{\mathbf C/\mathbf R}(cz)\bigr),
\qquad c\neq0.
\]
Differentiating the action of the abelian radical shows that the two complexified radicals act by the linear coordinate multipliers in \(A\) and \(\bar A\), respectively, up to nonzero scalars.

Work in either factor. The quadratic rank-one equation
\[
q=N(x)-\beta\gamma
\]
or its conjugate defines a nonzero element of \(\operatorname{Sym}^2\mathfrak n\) whose symmetrization annihilates the actual smooth module. These equations and the radical action are given in [Savin, A.2–A.4](https://arxiv.org/pdf/1909.05933#page=24).

The kernel of the symmetrized action on \(\operatorname{Sym}^2\mathfrak e\) is an \(\mathfrak e\)-submodule. The multiplicity-free decomposition is
\[
\operatorname{Sym}^2\mathfrak e
=
V(2\theta)\oplus\mathbf1\oplus W,
\tag{8}
\]
where \(W\) is irreducible, since \(\mathfrak e^\natural\) has type \(D_6\).

The parabolic degree of \(q\) is \(2\). Its projection onto the scalar summand therefore vanishes.

A nonzero projection onto the Cartan summand \(V(2\theta)\) would put that entire summand in the kernel by multiplicity one. In particular \(e_\theta^2\) would annihilate the representation. However, \(e_\theta\in\mathfrak n\) acts by a nonzero linear coordinate somewhere on \(\Omega\). Indeed, the cone spans the dual of the irreducible Levi module. A compactly supported smooth function near such a point shows that \(e_\theta^2\) acts nontrivially.

It follows that \(q\) belongs to \(W\), and hence all of \(W\) annihilates the module.

By [Arakawa–Moreau, §2, Proposition 2.2](https://arxiv.org/pdf/1506.00710#page=5),
\[
U(\mathfrak e)/\langle\operatorname{sym}W\rangle
\simeq
\mathbf C\times U(\mathfrak e)/J,
\tag{9}
\]
where \(J\) is the Joseph ideal.

The scalar summand in (9) would produce vectors killed by every element of \(\mathfrak n\). The coordinate multipliers have no common zero on the nonzero cone. Thus that summand acts by zero.

Consequently \(J\) annihilates the actual smooth representation in each factor. All these identities are identities on the stable space of smooth vectors, so they extend to products of derived operators. ∎

### Lemma 4.2 — Transfer of infinitesimal characters

On the real local minimal representation the action of \(Z(\mathfrak{sp}_6)\) factors through \(Z(\mathfrak g_2)\). In Harish–Chandra coordinates the map is
\[
T(x,y)=(x+2y,x+y,y).
\tag{10}
\]
At complex places the same identity holds separately on both complexified factors.

**Proof.** The center homomorphism is [Loke–Savin, equation (5)](https://arxiv.org/pdf/1705.07145#page=8). The coordinate formula follows from the infinitesimal-character calculation in [Harris–Khare–Thorne, Theorem 1.5 and its proof](https://arxiv.org/pdf/1909.05933#page=7).

In their highest-weight notation the input Harish–Chandra parameter is \((a+1,b+1)\), and the output is
\[
(a+2b+3,a+b+2,b+1).
\]
Thus (10) includes the \(\rho\)-shifts. Agreement on a sufficiently deep integral cone identifies the polynomial map.

The differences of the two central actions belong to the Joseph ideal of the split real minimal representation. The latter is the spherical minimal module of type \(E_{7(7)}\), as also recorded in [Tamori, Theorem 4.1 and Table 4](https://arxiv.org/pdf/1808.06213#page=9).

Lemma 4.1 transports these identities to both complexified factors. ∎

### Lemma 4.3 — Differentiation of the cuspidally paired kernel

The center identities of Lemma 4.2 hold on the integrals (4). Their maximal-compact-finite vectors are automorphic forms with the indicated infinitesimal characters.

**Proof.** Let \(D\) be any of the local annihilating operators established above. Compute the nonconstant Fourier coefficients of \(R_D\theta(f)\) along the abelian Albert radical \(N\). Differentiation under \([N]\) is justified by compactness.

Off rank one the coefficients vanish identically. For a nonzero rank-one element \(A\), the continuous evaluation formula in [Savin, A.8](https://arxiv.org/pdf/1909.05933#page=27) gives
\[
(R_D\theta(f))_A(g)
=
c_A\operatorname{ev}_A\bigl(\pi(g)d\pi(D)f\bigr)=0.
\]

Thus \(R_D\theta(f)\) is left \(N(\mathbf A)\)-invariant. Rational automorphy gives invariance under all rational Weyl conjugates of \(N(\mathbf A)\). Since \(E_7\) is simply laced, these contain all root subgroups. Their generated subgroup contains the image of split \(G(\mathbf A)\), by lifting to the simply connected cover, local generation by roots and density.

The resulting error term pairs to zero against the cusp form on \(G\). The same argument applied to
\[
R_X\theta(f)-\theta(d\pi(X)f)
\]
establishes equivariance of differentiation after cuspidal pairing. Compact averaging follows by the corresponding integrated identity.

Uniform moderate growth and cuspidal rapid decay justify differentiation of (4) and integration by parts in the \(G\)-variable. The central characters therefore transfer according to (10). Taking compact-finite vectors retains a nonzero Whittaker coefficient for some choice of data.

This argument only requires the rank-one continuity and growth properties stated in **(K)**. ∎

---

## 5. Cuspidality by normalized constant terms

### Proposition 5.1

Suppose that the weak standard transfer \(\Pi\) of \(\sigma\) is cuspidal. The global exceptional theta lift (4) is cuspidal on \(H_6\).

**Proof.**

#### Step 1. Good-place Hecke eigenvalues

Choose compact-finite data spherical outside a finite set. [Savin–Woodbury, Theorem 1.1 and §4.2.3](https://arxiv.org/pdf/1301.4542#page=12) identify the spherical Hecke action on the kernel with restriction along
\[
G_2(\mathbf C)\hookrightarrow\mathrm{Spin}_7(\mathbf C).
\]
The centralizer in this case is finite, so there is no auxiliary principal-\(\mathrm{SL}_2\) shift.

After pairing with \(\sigma^\vee\), the good-place eigencharacter on \(H_6\) is the corresponding image of the Satake character of \(\sigma_v\).

Pullback to \(S_6\) projects the dual parameter to \(\mathrm{SO}_7(\mathbf C)\). Its standard realization is the Satake parameter of \(\Pi_v\). Directly, for cocharacters from \(S_6\), the additional integral torus representatives of \(H_6\) commute with their values at the uniformizer, giving the same normalized spherical coset sums on pullback.

To test constant terms on all of \(H_6\), one may take right translates by representatives of
\[
H_6(\mathbf A)/\operatorname{im}S_6(\mathbf A).
\]
These can be taken compact at infinity and integral almost everywhere. At real places the extra similitude sign has a compact representative, and the complex quotient is trivial. These choices preserve compact-finiteness and all but finitely many spherical eigenvalues.

#### Step 2. Minimal proper support

Suppose a lift has a nonzero proper constant term. Since the isogeny identifies corresponding unipotent radicals, some pulled-back right translate \(u\) has a nonzero proper constant term on \(S_6\).

Choose a proper standard parabolic \(P=MN\), minimal under inclusion among those for which the **raw** constant term
\[
\Phi(g)=C_{S_6,P}u(g)=\int_{[N]}u(ng)\,dn
\tag{11}
\]
is nonzero as a function of its entire argument.

Transitivity of constant terms implies that \(\Phi\) is cuspidal along \(M\). In the notation of Bernstein–Lapid, \(\Phi\in\mathcal A_P^{\mathrm{cusp}}\).

#### Step 3. A genuine exponent with the original Hecke eigenvalues

Let \(A_P\) be the real split component of the center of \(M\). Use the twisted action
\[
(a\cdot\Phi)(g)=\delta_P(a)^{-1/2}\Phi(ag).
\tag{12}
\]

[Bernstein–Lapid, §6.2, equations (6.1)–(6.3) and (6.6)](https://arxiv.org/pdf/1911.02342#page=16) decompose \(\mathcal A_P^{\mathrm{cusp}}\) into generalized eigenspaces for this action. The polynomial dependence on \(H_P(a)\) has uniformly bounded degree on each vector.

Choose a generalized exponent \(\lambda\) with nonzero component. On that component apply a maximal nonvanishing product of operators of the form
\[
a\cdot-\lambda(a).
\]
The uniform degree bound guarantees termination. The resulting nonzero vector \(\Phi'\) is a genuine eigenvector of (12).

Both the generalized-exponent projections and these difference operators commute with the right spherical Hecke action. Every good-place eigenvalue of \(u\) is therefore retained.

By Iwasawa decomposition choose \(k\in K_{S_6}\) for which
\[
C(m)=\delta_P(m)^{-1/2}\Phi'(mk)
\tag{13}
\]
is nonzero. This is a compact-finite cusp form on \(M\), with \(A_P\)-character exactly \(\lambda\).

#### Step 4. Normalized Hecke transport

At a good place \(v\), omit the component \(k_v\) by spherical invariance and put
\[
F_x(m)=\delta_P(m)^{-1/2}\Phi'(mxk),
\qquad x\in S_6(F_v).
\]
For \(m_0\in M(F_v)\), \(n_0\in N(F_v)\),
\[
F_{m_0n_0x}(m)
=
\delta_P(m_0)^{1/2}F_x(mm_0).
\]
Thus \(x\mapsto F_x\) is a vector in normalized parabolic induction with coefficients in a smooth \(M(F_v)\)-module.

Evaluation at \(x=1\) yields \(C\). The normalized relative Satake formula gives
\[
R_M(\mathcal S_MT)C=\lambda_v(T)C,
\qquad
\mathcal S_MT(m)
=
\delta_P(m)^{1/2}\int_{N(F_v)}T(mn)\,dn.
\tag{14}
\]

This is exactly [Savin–Woodbury, equation (8) and Lemma 2.2](https://arxiv.org/pdf/1301.4542#page=4). Their lemma applies to arbitrary smooth coefficient modules.

Equations (11)–(14) use a single modulus normalization. The raw constant term in (11) carries the twisted split-center action in (12), and its realization as a normalized Levi form is (13). There is no second norm twist to insert in (14).

#### Step 5. Extract a cuspidal automorphic Levi representation

Use
\[
M(\mathbf A)=A_P\times M(\mathbf A)^1.
\]
Remove the character \(\lambda\) on the first factor. The restriction of \(C\) to \(M(\mathbf A)^1\) lies in the discrete cuspidal Hilbert spectrum.

Project onto a nonzero irreducible constituent, extend the projection \(A_P\)-scalarly, and restore \(\lambda\). The resulting cuspidal automorphic representation of \(M\) retains (14) at every good place since the projection commutes with the right action.

This establishes the required extraction without imposing semisimplicity on the original constant term.

#### Step 6. The contradiction in degree seven

Write
\[
M\simeq
\prod_{i=1}^k\mathrm{GL}_{d_i}\times\mathrm{Sp}_{2m},
\qquad
\sum_i d_i+m=3,\qquad k\geq1.
\]
Let the extracted representation have factors \(\rho_i\) and \(\tau_0\), retaining their actual norm twists.

Normalized Satake functoriality identifies the standard support with
\[
\Pi_0\boxplus
\bigboxplus_{i=1}^k(\rho_i\boxplus\rho_i^\vee).
\tag{15}
\]
Here \(\Pi_0\) is a weak standard transfer of \(\tau_0\), supplied by [Cai–Friedberg–Kaplan, Theorem 0.1](https://arxiv.org/pdf/1802.02637#page=2). Their result requires no genericity assumption on this smaller symplectic constituent. For \(m=0\), take \(\Pi_0=1\).

Expand \(\Pi_0\) into its general-linear cuspidal support. Formula (15) now gives proper multiblock cuspidal data whose unramified constituents agree almost everywhere with the single degree-seven cuspidal representation \(\Pi\).

This is impossible by [Jacquet–Shalika, *On Euler Products II*, Theorem 4.4](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=34). Their [§4.2, p. 806](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=31) includes real norm twists, as needed for the restored exponent \(\lambda\).

Every proper constant term must therefore vanish. The right translates considered in Step 1 prove this on \(H_6\) itself. ∎

In particular, the proof excludes proper-support contributions without an archimedean discrete-series hypothesis or a separate assumption about a lower-rank global theta lift.

---

## 6. Finite local comparison

Choose a cuspidal constituent \(\Sigma\) of the global lift with nonzero Petersson projection and nonzero Whittaker coefficient. Such a constituent exists by Propositions 3.1 and 5.1 and the compact-finiteness of Lemma 4.3.

Pairing the kernel against vectors of \(\sigma^\vee\) and \(\Sigma^\vee\), then fixing nonzero data away from one place, supplies a nonzero equivariant local pairing. At finite places this gives an actual quotient of the local minimal representation onto the corresponding tensor product by smooth admissibility. At infinity choose a nonzero pairing against a cuspidal vector in the contragredient of the selected constituent. Its dependence on translating the kernel vector by the maximal compact of $E_7$ is continuous by uniform moderate growth and cuspidal rapid decay. Compact averaging as in Lemma 4.3 and Peter–Weyl give a compact-finite kernel vector for which the pairing remains nonzero. Fixing the other data yields a nonzero pairing on the Harish–Chandra modules and the required quotient onto the irreducible pair. The same argument applies after selection of the symplectic restriction constituent.

By [Labesse–Schwermer, Theorem 5.2.1](https://arxiv.org/pdf/1812.03033#page=11), choose a cuspidal automorphic constituent \(\tau\) of the restriction of \(\Sigma\) to \(S_6\). We require one such constituent, with its actual local restriction constituents.

### Proposition 6.1 — The global symplectic parameter

The global Arthur parameter of \(\tau\) is
\[
\Psi=\Pi[1].
\tag{16}
\]

**Proof.** Its standard parameters at almost all places are those of \(\Pi\).

Write the global Arthur parameter as \(\boxplus_i\mu_i[b_i]\). The associated general-linear cuspidal support expands into the blocks
\[
\mu_i|\det|^{(b_i-1)/2},
\quad \mu_i|\det|^{(b_i-3)/2},
\quad\ldots,\quad
\mu_i|\det|^{-(b_i-1)/2}.
\]
The uniqueness theorem of Jacquet–Shalika forces a single block of length one equal to \(\Pi\).

This uses **(A)** with the global-to-local convention recalled in [Hazeltine–Liu–Lo, §6.1](https://arxiv.org/pdf/2404.05773#page=23). ∎

### Proposition 6.2 — Localization without finite-place Ramanujan

At each finite place \(v\),
\[
\operatorname{Std}\phi_{\tau_v}
\simeq\operatorname{rec}_v(\Pi_v).
\tag{17}
\]

**Proof.** Put \(R_v=\operatorname{rec}_v(\Pi_v)\). The local component of (16) has standard parameter
\[
\bigoplus_j
\rho_j|\cdot|^{x_j}\otimes S^D_{a_j}\otimes S^A_1,
\qquad |x_j|<\tfrac12,
\tag{18}
\]
where \(\rho_j\) is unitary, \(S^D\) denotes the Deligne factor and \(S^A\) the auxiliary Arthur factor.

The strict exponent bound follows from the standard bounds for a unitary cuspidal general-linear representation. See [Blomer–Brumley, pp. 1–2](https://arxiv.org/pdf/1003.0559#page=2) and [Hazeltine–Liu–Lo, equation (6.1)](https://arxiv.org/pdf/2404.05773#page=23).

By orthogonality, decompose
\[
R_v=R_+\oplus R_0\oplus R_+^\vee
\]
according to positive, zero and negative exponents. Write \(\phi\) for the ordinary \(\mathrm{SO}_7\)-valued parameter with standard realization \(R_v\).

The extended Arthur packet of (18) is constructed from the normalized modules
\[
\left(
\mathop{\times}_{x_j>0}
\mathrm{St}(\rho_j,a_j)|\det|^{x_j}
\right)\rtimes\tau_0,
\qquad
\tau_0\in\Pi_{R_0},
\tag{19}
\]
with exponents arranged in decreasing order. See [Hazeltine–Liu–Lo, equations (2.3)–(2.4)](https://arxiv.org/pdf/2404.05773#page=9).

We must verify that the actual module containing \(\tau_v\) gives its ordinary Langlands parameter.

The representation \(\Pi_v\) is generic by cuspidality of \(\Pi\). [Gan–Ichino, §B.2 and Proposition B.1](https://arxiv.org/pdf/1409.6824#page=57) applied to \(\mathrm{GL}_7\) gives regularity of the adjoint factor at \(s=1\), equivalently regularity of \(L(s,\operatorname{End}R_v)\) there.

Since \(R_v\) is orthogonal,
\[
\operatorname{Ad}_{\mathrm{SO}_7}\phi
\simeq\wedge^2R_v
\]
is a direct summand of \(\operatorname{End}R_v\) as a Weil–Deligne representation. Local Artin factors have no zeros. Its \(L\)-factor is therefore regular at \(1\).

Apply Gan–Ichino again, now to \(\mathrm{Sp}_6\). The ordinary packet of \(\phi\) is generic. Their hypotheses in §B.2 are available for general linear and classical groups.

The Langlands quotients of the modules (19) exhaust the ordinary packet by [Atobe, Theorems 3.1(5) and 3.2](https://arxiv.org/pdf/1812.06607#page=10). For these quotients, [Heiermann, Theorem 3.2(iv)⇒(ii)](https://arxiv.org/pdf/1504.04524#page=10) implies that the standard modules themselves are irreducible.

Thus the actual restriction constituent \(\tau_v\) has parameter \(\phi\). We have not needed to choose \(\tau_v\) to be generic.

Only the auxiliary factor \(S^A_1\) disappears in passing from (18) to (17). Every \(S^D_{a_j}\) is retained. ∎

### Proposition 6.3 — Exceptional finite localization

At every finite place \(v\),
\[
r_7\phi_{\sigma_v}\simeq\operatorname{rec}_v(\Pi_v).
\]
Moreover, \(\sigma_v\) is uniquely determined among generic representations by this standard parameter.

**Proof.** The local quotient obtained from the global pairing places \(\sigma_v\) in the \(\mathrm{PGSp}_6\) branch of [Gan–Savin, Theorem 1.1 and Main Theorem (iv)(b)](https://arxiv.org/pdf/2209.07346#page=2).

Their diagram uses the \(\mathrm{PGSp}_6(F_v)\)-orbit of constituents of the restriction to \(\mathrm{Sp}_6(F_v)\). Proposition 6.2 identifies the parameter of an actual member of this orbit. Commutativity gives the asserted seven-dimensional identity.

Griess’s theorem applied to the entire parameter image makes the \(G_2\)-valued parameter unique up to simultaneous conjugacy.

[Gan–Savin, §3.4](https://arxiv.org/pdf/2209.07346#page=12) proves that nontempered fibers are singletons and nondiscrete tempered fibers have a unique generic member. For the discrete parameters, Gan–Savin [Proposition 3.2](https://arxiv.org/pdf/2209.07346#page=13) proves generic uniqueness in the spade and club families, and [Proposition 8.1](https://arxiv.org/pdf/2209.07346#page=23) does so in the diamond family.

These statements cover residue characteristic \(3\). The qualification there concerning internal packet labeling does not prevent these generic uniqueness conclusions. ∎

Equation (2) follows by **(GL7)**. In particular, no argument identifying only the semisimplified Weil representation has been substituted for monodromy compatibility.

---

## 7. Archimedean localization

By [Cai–Friedberg–Kaplan, Remark 4.9](https://arxiv.org/pdf/1802.02637#page=41), the weak transfer of \(\tau\) may be chosen with its actual archimedean functorial transfer. Its general-linear support equals that of \(\Pi\) by Proposition 6.1 and Jacquet–Shalika uniqueness. Hence
\[
\operatorname{Std}\phi_{\tau_v}
\simeq\operatorname{rec}_v(\Pi_v),
\qquad v\mid\infty.
\tag{20}
\]

We record a useful consequence of the normalization. The archimedean components of \(\Pi\) are tempered. Indeed their real inducing exponents have absolute value less than \(1/2\) by the all-place general-linear bound; see [Müller–Speh, Proposition 3.3](https://arxiv.org/pdf/math/0211030#page=17). Integral infinitesimal characters put these exponents in \(\frac12\mathbf Z\). Thus they vanish. The complex character convention and real two-dimensional parameter convention used in this assertion are given in [Knapp, §§3–4](https://www.math.utah.edu/~ptrapa/math-library/knapp/knapp-LLC-gln.pdf#page=6).

Consequently the symplectic parameter in (20) is bounded. Lemma 4.2 determines the infinitesimal character of \(\sigma_v\) in the integral lattice, since (10) has an integral inverse on its image.

### 7.1. Real places

Write
\[
D_j=\operatorname{Ind}_{W_{\mathbf C}}^{W_{\mathbf R}}
(z/|z|)^j,\qquad j>0,\qquad
\epsilon=\operatorname{sgn}.
\]

For regular integral infinitesimal character, [Harris–Khare–Thorne, Fact 1.4](https://arxiv.org/pdf/1909.05933#page=6) identifies the generic unitary representation of split \(G_2(\mathbf R)\) as the appropriate discrete series. Its standard parameter is determined by the three distinct positive standard weights and determinant one.

We treat the singular cases explicitly.

### Lemma 7.1 — Exclusion of positive real exponents

A generic unitary representation of split \(G_2(\mathbf R)\) with singular integral infinitesimal character is tempered.

**Proof.** By Vogan’s generic standard-module theorem, a generic Langlands quotient has irreducible standard module. See [Shahidi, §10.2, p. 56](https://sites.math.rutgers.edu/~sdmiller/l-functions/shahidi-korea.pdf#page=56).

There are two possible kinds of positive real inducing exponent.

**Toral inducing data.** A nonzero singular real integral infinitesimal character is Weyl-conjugate to \(a\beta\) with \(\beta\) a primitive root and \(a\) a positive integer. On the perpendicular direction the real exponent is zero.

The zero-exponent rank-one tempered induction on the full \(\mathrm{GL}_2(\mathbf R)\) Levi includes the limit-of-discrete-series alternative. It belongs to the toral case by induction in stages.

Move \(\beta\) to a simple root of the same length, using invariance of the composition factors of principal series under Weyl conjugacy. The radial rank-one parameter is
\[
u=\langle a\beta,\beta^\vee\rangle=2a.
\]

For odd sign the rank-one principal series is reducible, so induction in stages contradicts irreducibility of the full standard module.

For even sign the rank-one module admits an invariant Hermitian form which is indefinite. In the compact picture, let \(e_k\) denote the weight-\(k\) vectors. Differentiation of the diagonal Lie-algebra element gives the usual adjacent-weight recurrence. Invariance forces
\[
(1+u)\langle e_2,e_2\rangle
=
(1-u)\langle e_0,e_0\rangle .
\]
Since \(u=2a>1\), the two nonzero norms have opposite signs.

The radial representation has unitary central action. Its indefinite invariant form on the full Levi induces an indefinite invariant form on the full principal series, as can be seen using sections supported in a compact chart. An irreducible unitarizable representation cannot admit an invariant nondegenerate Hermitian form of this signature.

This excludes all nonzero toral radial exponents. The underlying real rank-one and full \(\mathrm{GL}_2\) conventions are those of [Knapp, §§1–2](https://www.math.stonybrook.edu/~aknapp/pdf-files/corvallis-GL2.pdf#page=4).

**Discrete-series Levi data.** Let \(\alpha\) be the Levi simple root and \(\delta\) the remaining simple root. Write
\[
\lambda=m\alpha/2+\nu,\qquad m>0,\qquad \nu\perp\alpha,
\]
with positive split exponent.

For the positive root \(\beta\) perpendicular to \(\alpha\), the coroot is respectively
\[
\beta^\vee=\alpha^\vee+2\delta^\vee
\quad\text{or}\quad
\beta^\vee=3\alpha^\vee+2\delta^\vee.
\]
Therefore
\[
n=\langle\lambda,\beta^\vee\rangle>0,
\qquad n\equiv m\pmod2.
\]

The fixed root line in the dual unipotent radical affords the primitive determinant character of the dual \(\mathrm{GL}_2\) Levi. Its sign is \(e\equiv m+1\pmod2\), since \(\det D_m=\epsilon^{m+1}\).

Use the real local coefficient, varying only the split exponent \(\nu\) while holding \(m\) fixed. Up to a holomorphic nonvanishing factor, the fixed root contributes
\[
\frac{\Gamma_{\mathbf R}(1-n+e)}
     {\Gamma_{\mathbf R}(n+e)}.
\tag{21}
\]
It has a pole because \(n\) and \(e\) have opposite parity.

For completeness, the remaining four roots form two reflection pairs. Each pair gives an irreducible two-dimensional Weil summand with angular weight \(|k|m\), where \(|k|=1\) or \(3\), and positive split argument \(t\). Its Artin gamma quotient is, up to an invertible factor,
\[
\frac{\Gamma_{\mathbf C}(1-t+|k|m/2)}
     {\Gamma_{\mathbf C}(t+|k|m/2)}.
\]
The denominator is finite and nonzero. Neither pair can cancel the pole in (21).

The calculation uses [Shahidi, Proposition 2.4 and its corollary, Theorem 3.1, equations (3.5)–(3.13)](https://www.math.purdue.edu/~fshahidi/articles/Shahidi%20%5B1985%2C%2035pp%5D---Local%20coefficients%20as%20Artin%20factors%20for%20real%20groups.pdf#page=15), with the sign and Weyl-representative corrections of [AGIKMS, Remark 2.6.2 and Proposition 2.7.3](https://arxiv.org/pdf/2410.13504#page=53). The representative discrepancy changes an invertible scalar and leaves the pole calculation intact.

The ordinary intertwiner is holomorphic and nonzero in this positive chamber by [Langlands, Lemmas 3.10–3.11](https://publications.ias.edu/sites/default/files/irred-ps.pdf#page=51). If the standard module were irreducible, the opposite module, which has the same composition factors, would also be irreducible. The intertwiner would be an isomorphism.

The defining local-coefficient identity between the two holomorphic nonzero Whittaker functionals would then make a pole impossible.

There is no remaining proper Levi with positive split exponent. The representation is tempered. ∎

### Lemma 7.2 — Singular real parameter comparison

The following table gives the common standard parameter of the exceptional theta pair in the singular integral cases.

| Standard infinitesimal weights | Standard parameter |
|---|---|
| \(0,\pm a,\pm a,\pm2a\), \(a>0\) | \(2D_{2a}\oplus D_{4a}\oplus\epsilon\) |
| \(0,0,0,\pm a,\pm a\), \(a>0\) | \(2D_{2a}\oplus1\oplus2\epsilon\) |
| \(0^7\), spherical | \(1^7\) |
| \(0^7\), nonspherical | \(1^3\oplus\epsilon^4\) |

**Proof.** By (10), the two walls in the dominant chamber give the triples \((2a,a,a)\) and \((a,a,0)\). Lemma 7.1 gives boundedness of the exceptional parameter.

Its integral weights imply \(\phi(-1)=1\). The image of \(j\in W_{\mathbf R}\) is therefore an involution.

Every nonidentity involution in \(G_2(\mathbf C)\) has four negative eigenvalues in the seven-dimensional representation. One may see this in the \(\mathrm{SL}_3\)-subgroup using \(\operatorname{diag}(-1,-1,1)\) and the decomposition \(1\oplus3\oplus3^\vee\).

For the first wall, determinant one forces the remaining character to be \(\epsilon\). For the three-zero wall, the two copies of \(D_{2a}\) already contribute two negative eigenvalues. The residual three-dimensional summand must therefore have two sign characters.

We check the same assertion on the symplectic side using the actual restriction. The first wall is again forced by the determinant. For the three-zero wall, the orthogonal multiplicity space of the two copies of \(D_{2a}\) admits an isotropic decomposition. The corresponding tempered induction is from
\[
\mathrm{GL}_2(\mathbf R)\times\mathrm{Sp}_2(\mathbf R).
\]
The \(\mathrm{GL}_2\) discrete-series factor with parameter \(D_{2a}\) has central value \(-1\) on \(-I_2\).

The representation \(\tau_v\) comes by restriction from \(\mathrm{PGSp}_6(\mathbf R)\), so the central element \(-I_6\) acts trivially. Under the displayed Levi embedding it is the pair \((-I_2,-I_2)\). The residual \(\mathrm{Sp}_2\) constituent must therefore have odd central sign. Its standard parameter is \(1\oplus2\epsilon\), rather than the trivial three-dimensional parameter. This proves the second row.

At the origin the symplectic parameter is of the form
\[
1^{7-2k}\oplus\epsilon^{2k},\qquad 0\leq k\leq3.
\]
It is toral, and the corresponding principal series has central value \((-1)^k\) at \(-I_6\). Hence \(k=0\) or \(2\). These give exactly the two possibilities on the exceptional side.

It remains to match the two origin rows. At the zero infinitesimal character the trivial toral datum is spherical. The nontrivial sign datum has no compact-fixed vectors. The actual quotient in the real exceptional correspondence preserves sphericality in both directions. Indeed, the two compact-invariant spaces of the minimal representation are cyclic, generated by the common spherical vector, by [Loke–Savin, Propositions 4.3 and 4.7](https://arxiv.org/pdf/1705.07145#page=8). Taking compact invariants is exact. A spherical quotient on one side forces the image of the common generator to be nonzero, so the other quotient is spherical as well.

Thus the two origin rows agree. ∎

The regular case and Lemmas 7.1–7.2 prove (1) at every real place in the stated integral range.

Strong control of fusion identifies the exceptional parameter. Uniqueness of the generic member of its real tempered packet follows from [Shelstad, *Tempered Endoscopy for Real Groups III*, §11](https://sites.rutgers.edu/diana-shelstad/wp-content/uploads/sites/189/2019/10/shelstadtempend3.pdf#page=42), using the unique Whittaker datum of split \(G_2\).

### 7.2. Complex places

Use the normalized character convention
\[
\phi(z)=z^\lambda\bar z^\mu.
\tag{22}
\]
The infinitesimal character determines separate Weyl orbits. The Langlands parameter requires a simultaneous Weyl orbit. These conventions and the classification are given in [Mœglin–Renard, equations (2.5)–(2.8), Proposition 2.1, Proposition 3.2 and Corollary 3.3](https://arxiv.org/pdf/1604.07328#page=6).

Lemma 4.2 and (20) identify the separate standard weight multisets. They imply integrality of both \(\lambda,\mu\) and
\[
W\mu=-W\lambda.
\tag{23}
\]
Indeed, in the standard representation the weights have the form
\[
0,\ \pm b_1,\ \pm b_2,\ \pm b_3,
\qquad b_1+b_2+b_3=0.
\]
An unordered signed triple of this form determines its \(G_2\) Weyl orbit. If some signs in the triple can be changed while preserving the sum, the changed subset has sum zero, giving either a zero entry or the complementary opposite pair. This introduces no ambiguity beyond permutation and overall sign. The argument includes repeated and zero weights.

### Lemma 7.3 — Simultaneous Weyl position

Let \(\sigma_v\) be generic on \(G_2(\mathbf C)\), with integral exponents in (22) satisfying (23). Then its parameter is simultaneously conjugate to \((\lambda,-\lambda)\).

**Proof.** Let \(X(\lambda,\mu)\) denote the normalized principal series. First move \(\lambda+\mu\) into the dominant chamber. On the zero Levi of this sum, every root pairing is opposite or zero. The principal series there is tempered and irreducible by [Mœglin–Renard, Lemma 2.3(iii)](https://arxiv.org/pdf/1604.07328#page=7) applied to induction from the torus.

Induction in stages now gives a genuine standard module, including when the real inducing exponent is singular. Genericity implies its irreducibility by [Vogan’s theorem as recalled in Shahidi, §10.2](https://sites.math.rutgers.edu/~sdmiller/l-functions/shahidi-korea.pdf#page=56).

For each coroot put
\[
p=\langle\lambda,\alpha^\vee\rangle,\qquad
q=\langle\mu,\alpha^\vee\rangle.
\]
Its adjoint Artin factor is
\[
\Gamma_{\mathbf C}(s+\max(p,q)).
\tag{24}
\]
Indeed
\[
z^p\bar z^q=(z/|z|)^{p-q}|z|_{\mathbf C}^{(p+q)/2},
\]
so the angular contribution is \(|p-q|/2\). See [Knapp, pp. 405–406, equations (4.4) and (4.6)](https://www.math.utah.edu/~ptrapa/math-library/knapp/knapp-LLC-gln.pdf#page=7).

We prove regularity of the adjoint \(L\)-factor at \(1\) directly.

A pole of (24) there would give \(p,q<0\) for some root. Move its negative to a simple root by simultaneous Weyl action. The composition factors are unchanged by Mœglin–Renard, Proposition 2.1. The new rank-one pairings \(P=-p,Q=-q\) are positive integers.

The normalized rank-one induction \(I(P,Q)\) then has a proper finite-dimensional quotient
\[
\operatorname{Sym}^{P-1}\mathbf C^2
\otimes\overline{\operatorname{Sym}^{Q-1}\mathbf C^2}.
\]
To see the normalization, its upper-unipotent coinvariant has exponents \((1-P,1-Q)\). Normalized Frobenius reciprocity yields the embedding into \(I(-P,-Q)\). Dualizing gives the asserted quotient, with the corresponding central twist on the full rank-one Levi.

Exact induction contradicts irreducibility of the full standard module. This proves the required regularity.

Applying (24) to both opposite roots therefore gives
\[
\langle\lambda,\alpha^\vee\rangle
\langle\mu,\alpha^\vee\rangle\leq0
\qquad\text{for every root }\alpha.
\tag{25}
\]

Make \(\lambda\) dominant, then use its stabilizer to make \(\mu\) antidominant on the zero subsystem. Inequality (25) makes \(\mu\) antidominant on every remaining simple coroot. By (23), this forces
\[
\mu=-\lambda.
\]

This is a simultaneous Weyl normalization and remains valid at singular weights. ∎

The rank-one normalization has two immediate controls. The induction \(I(1,1)\) has the trivial quotient. The induction \(I(1,-1)\) is tempered. Treating the two complexified centers as a single exponent would fail to distinguish these cases.

Lemma 7.3 proves boundedness and the required simultaneous matching of standard characters. The complex correspondence is a singleton on each parameter by Mœglin–Renard, Corollary 3.3. This proves both (1) and generic uniqueness at the complex places.

---

## 8. Completion of the proof of Theorem 1

Given \(\rho\), Lemma 2.1 produces a globally generic cuspidal descent \(\sigma\) with weak standard transfer \(\Pi\).

Propositions 3.1 and 5.1 give a nonzero cuspidal exceptional theta lift over \(F\). Propositions 6.1–6.3 identify every finite local parameter. Section 7 identifies every archimedean parameter in the asserted integral range.

If two globally generic cuspidal representations have the same standard transfer, Proposition 6.3 identifies their finite local components. Lemmas 7.1–7.3 and the regular real case identify their archimedean components. Their restricted tensor products are isomorphic.

Conversely, a representation \(\sigma\) in the stated automorphic range has a unique weak cuspidal standard transfer by general-linear strong multiplicity one. Its geometric partner under **(GL7)** has the unique exceptional structure of Lemma 2.2.

These constructions are inverse. Equation (2) follows from (1) and **(GL7)**. ∎

---

# Verification checklist

The following tests isolate the points at which a change of normalization, an omitted quotient, or a stronger interpretation of an available theorem would affect the proof.

| Check | Required verification | Result |
|---|---|---|
| Arithmetic scope | Absolutely irreducible geometric standard representation, cuspidal algebraic partner, exact finite comparison | Explicit **(GL7)** |
| Exterior-cube descent | Establish both the pole and the almost-everywhere exceptional Satake condition | Lemma 2.1 |
| Recovery of \(G_2\) | Verify characteristic-polynomial type and semisimplicity of tensor constructions | Lemma 2.2 |
| Global kernel | Use the smooth local minimal representations and rank-one coefficient realization of A.8 | Explicit **(K)** |
| Global unfolding | Retain \(\sum_{\gamma\in Q(F)}\) and \(H(\mathbf A)V(F)\backslash G(\mathbf A)\) | Equations (5)–(7) |
| Spherical cone coefficient | Use integral support, primitive normalization and \(\operatorname{vol}Q(\mathcal O_v)=1\) | Proposition 3.1 |
| Complex Joseph action | Rank-one quadratic kills the module, grading excludes the scalar projection, nonzero highest-root multiplier excludes the Cartan projection | Lemma 4.1 |
| Joseph quotient | Exclude the scalar summand of \(\mathbf C\times U/J\) using the nonzero cone | Equation (9) |
| Center normalization | Evaluate \(T(a+1,b+1)=(a+2b+3,a+b+2,b+1)\) in both complexified factors | Lemma 4.2 |
| Derived action | Use compact Fourier coefficient differentiation and invariance of the error under root subgroups | Lemma 4.3 |
| Cuspidality | Pick a minimal proper parabolic with nonzero raw constant term on the full variable | Equation (11) |
| Generalized exponent | Pass to a genuine exponent by a maximal nonvanishing product of twisted differences | Equation (12) |
| Modulus | Check \(C(m)=\delta_P^{-1/2}\Phi'(mk)\) and \(\mathcal S_MT=\delta_P^{1/2}\int T(mn)\,dn\) | Equations (13)–(14) |
| Proper Levi support | Retain norm twists and apply uniqueness of associate general-linear cuspidal data | Equation (15) |
| Actual restriction | Select an automorphic constituent of \(\Sigma|_{\mathrm{Sp}_6}\) with its local restriction orbit | Section 6 |
| Global parameter | Eliminate every block except \(\Pi[1]\) | Proposition 6.1 |
| Extended finite packet | Use Gan–Ichino regularity and Heiermann irreducibility for all normalized standard modules | Proposition 6.2 |
| Monodromy | Remove \(S^A_1\) while preserving \(S^D_{a_j}\) | Equation (18) |
| Residue characteristic \(3\) | Use the generic-fiber assertions of Gan–Savin independently of the complete internal labeling | Proposition 6.3 |
| Real positive exponents | Exclude the toral radial cases and the discrete-Levi local-coefficient pole | Lemma 7.1 |
| Three-zero real wall | Evaluate \(-I_6\) on the actual \(\mathrm{GL}_2\times\mathrm{Sp}_2\) inducing datum | Lemma 7.2 |
| Real origin | Use cyclic compact-invariant spaces to match sphericality | Lemma 7.2 |
| Complex normalization | Verify \(\Gamma_{\mathbf C}(s+\max(p,q))\) and the rank-one quotient for positive integral pairings | Equation (24) |
| Complex singular weights | Check opposite-root inequalities and use the stabilizer of \(\lambda\) on the zero subsystem | Equation (25) |
| Global uniqueness | Obtain local isomorphism everywhere before concluding global isomorphism | Section 8 |

## Final proof status

The manuscript is confined to the integral, globally generic locus with cuspidal standard transfer. Its arithmetic conclusion remains conditional on **(GL7)**. The global minimal realization and symplectic classification are identified separately as **(K)** and **(A)** so that their exact use is open to review.

The cuspidality argument uses the cuspidal degree-seven standard partner and the normalized constant-term calculation. It requires no real discrete-series hypothesis. The complex cone calculation establishes the two Joseph actions directly on Savin’s local model. The finite argument accommodates nonzero monodromy without assuming finite-place Ramanujan.

The source verification used the public [HKT manuscript](https://api.repository.cam.ac.uk/server/api/core/bitstreams/558a0916-9ec1-413e-a174-f270abf5b37b/content) and arXiv version of the [published article](https://doi.org/10.24033/asens.2533). The complete publisher-typeset body was unavailable for comparison.

No nonintegral extensions, unrestricted packet assertions, or novelty claims are included. This is a mathematical manuscript, not an end-to-end Lean formalization.
