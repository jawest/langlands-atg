# A finite general linear companion criterion for cuspidality

## Abstract

Let \(G\) be a connected reductive group over a number field, and prescribe unramified Satake parameters at almost all finite places. We give a sufficient criterion for every automorphic eigenfunction with those parameters to be cuspidal. The criterion uses the cuspidal supports of finitely many isobaric general linear companions.

A nonzero proper constant term forces an exact cancellation identity among twists of these cuspidal supports by a single global Hecke quasicharacter. Summing the identity over twist classes gives finite numerical obstructions. When the companions arise from a geometric Galois parameter through general linear reciprocity, one obstruction admits a nonnegative integral formula in terms of algebraic monodromy. It is positive on a full-derived-rank locus.

We prove the criterion for split groups and give a powered version for nonsplit groups using the relative Satake quotient and Adams operations. The criterion addresses cuspidality of an existing automorphic eigenfunction. The existence of such an eigenfunction remains a separate problem.

## 1. Setting and conventions

Let \(F\) be a number field with adeles \(\mathbf A\). Write
\[
[G]=G(F)\backslash G(\mathbf A),
\qquad
C_F=F^\times\backslash\mathbf A^\times.
\]

Initially suppose that \(G\) is split connected reductive. Choose a split maximal torus \(T\), a Borel subgroup containing it and the associated standard parabolic subgroups. Write
\[
D=\widehat G,\qquad \widehat T\subset D,\qquad W=W(G,T).
\]

Identify
\[
X_*(T)=X^*(\widehat T).
\]

Suppose semisimple conjugacy classes
\[
s_v\in D(\mathbf C)/\!\sim
\]
are prescribed outside a finite set of places. Choose representatives \(t_v\in\widehat T(\mathbf C)\).

We use normalized Satake parameters, Haar measures giving hyperspecial compact subgroups volume one, and the right Hecke action
\[
R(f)\phi(g)=\int_{G(F_v)}f(h)\phi(gh)\,dh.
\]
Our convention identifies the characteristic function of the torus coset \(\lambda(\varpi_v)T(\mathcal O_v)\) with the monomial \(e^\lambda\).

An automorphic eigenfunction in this note is a continuous automorphic function on \([G]\), spherical and a simultaneous eigenfunction for the spherical Hecke algebras outside a finite set, with the specified normalized parameters. The usual smooth automorphic forms are included.

For an irreducible algebraic representation \(R\) of \(D\), an **isobaric companion** is an isobaric automorphic representation \(\Pi_R\) of \(\mathrm{GL}_{\dim R}(\mathbf A)\) whose normalized unramified parameter is \(R(s_v)\) at almost every place.

We allow cuspidal representations twisted by arbitrary Hecke quasicharacters. All isobaric decompositions use normalized induction.

Let
\[
\mathscr C_F=
\bigoplus_{d\geq 1}
\bigoplus_{\substack{\pi\text{ cuspidal}\\
\text{on }\mathrm{GL}_d(\mathbf A)}}
\mathbf C[\pi]
\]
be the free complex vector space on global cuspidal isomorphism classes. For an isobaric representation
\[
\Pi=\pi_1\boxplus\cdots\boxplus\pi_r
\]
put
\[
[\Pi]=\sum_{i=1}^r[\pi_i]\in\mathscr C_F.
\]

If \(\mathcal O\) is an orbit of cuspidal classes under twisting by Hecke quasicharacters through the determinant, let \(m_{\mathcal O}(\Pi)\) count the constituents of \(\Pi\) in that orbit, with multiplicity. Similarly, let \(m_d(\Pi)\) count its degree-\(d\) cuspidal constituents.

In particular, \(m_1(\Pi)\) counts its Hecke-character constituents.

## 2. The finite companion criterion

Let \(P=MN\) be a standard maximal proper parabolic subgroup. Choose a cocharacter
\[
\chi:\mathbf G_m\longrightarrow Z(M)
\]
whose image is noncentral in \(G\).

Equivalently, the corresponding dual weight has nontrivial restriction to a maximal torus of \(D_{\mathrm{der}}\).

Write \(\Omega_\chi=W\chi\). Define
\[
P_\chi(t,z)=
\prod_{\mu\in\Omega_\chi}(1-\mu(t)z^{-1})
\]
and
\[
Q_\chi(t,z)=
P_\chi(t,z)P_\chi(t^{-1},z^{-1}).
\]

Both are Weyl-invariant Laurent polynomials in the torus variables and \(z\).

For each maximal proper parabolic choose either
\[
A_\chi=P_\chi
\qquad\text{or}\qquad
A_\chi=Q_\chi.
\]
More generally, the argument applies to any Weyl-invariant Laurent polynomial divisible by \(P_\chi\).

The character-ring description of Weyl-invariant Laurent polynomials gives a finite expansion
\[
A_\chi(t,z)=
\sum_{R,j}c_{\chi,R,j}\operatorname{tr}R(t)z^j.
\tag{2.1}
\]
For the two displayed choices the coefficients are integers.

Assume that isobaric companions exist for the finitely many irreducible representations \(R\) occurring in these expansions.

### Theorem 2.1. Exact cancellation

Suppose an automorphic eigenfunction with good parameters \(s_v\) has a nonzero constant term along \(P\).

Then there exists a continuous global Hecke quasicharacter
\[
\eta:C_F\longrightarrow\mathbf C^\times
\]
such that
\[
\boxed{
\sum_{R,j}c_{\chi,R,j}
\left[\Pi_R\otimes(\eta^j\circ\det)\right]=0
\quad\text{in }\mathscr C_F.
}
\tag{2.2}
\]

The same \(\eta\) works for every Laurent polynomial divisible by \(P_\chi\) for which the required companions are available.

### Corollary 2.2. Twist-class obstruction

Under the hypotheses of Theorem 2.1, for every Hecke-twist orbit \(\mathcal O\),
\[
\boxed{
\sum_{R,j}c_{\chi,R,j}m_{\mathcal O}(\Pi_R)=0.
}
\tag{2.3}
\]

In particular, for every \(d\geq1\),
\[
B_{\chi,d}:=
\sum_{R,j}c_{\chi,R,j}m_d(\Pi_R)=0.
\tag{2.4}
\]

**Proof.** Twisting preserves each twist orbit and each degree. Apply the corresponding coefficient-sum functionals to (2.2). \(\square\)

### Corollary 2.3. Automatic cuspidality

Suppose that for every standard maximal proper parabolic there exists a twist orbit \(\mathcal O\) for which
\[
\sum_{R,j}c_{\chi,R,j}m_{\mathcal O}(\Pi_R)\ne0.
\]

Then every automorphic eigenfunction with the prescribed good Satake parameters has vanishing proper constant terms. In particular, every nonzero such automorphic form is cuspidal.

It suffices to find, for each maximal proper parabolic, a degree \(d\) with \(B_{\chi,d}\ne0\).

For the choice \(A_\chi=Q_\chi\), a particularly useful sufficient condition is
\[
\boxed{
B_\chi:=
\sum_{R,j}c_{\chi,R,j}m_1(\Pi_R)>0
}
\tag{2.5}
\]
for every maximal proper parabolic.

**Proof.** Constant terms are transitive under inclusion of parabolic subgroups. If a proper constant term is nonzero, some maximal proper parabolic containing the corresponding parabolic also has a nonzero constant term. Rational conjugacy reduces to the chosen standard representatives. Corollary 2.2 gives a contradiction. \(\square\)

Only finitely many general linear companions enter this criterion. Moreover, only finitely many twist orbits can occur in their combined cuspidal supports.

## 3. Proof of the exact cancellation theorem

### 3.1. The normalized constant term

Let \(\phi\) have a nonzero constant term along \(P=MN\). After right translation, we may assume that
\[
C(m)=
\delta_P(m)^{-1/2}
\int_{N(F)\backslash N(\mathbf A)}
\phi(nm)\,dn
\tag{3.1}
\]
satisfies \(C(1)\ne0\).

The translation enlarges the exceptional set by at most finitely many finite places. The quotient \(N(F)\backslash N(\mathbf A)\) is compact, so the integral defines a continuous function. The product formula and invariance of the unipotent quotient measure under rational conjugation imply that \(C\) is a function on
\[
[M]=M(F)\backslash M(\mathbf A).
\]

Fix a retained good finite place \(v\). Write \(K_v\) for the hyperspecial subgroup and \(K_{M,v}=K_v\cap M(F_v)\).

The normalized parabolic constant-term map on Hecke functions is
\[
\mathcal S_P f(m)=
\delta_P(m)^{1/2}
\int_{N(F_v)}f(mn)\,dn.
\tag{3.2}
\]

We claim that
\[
C_{R(f)\phi}=R_M(\mathcal S_P f)C_\phi.
\tag{3.3}
\]

Indeed, use the Iwasawa decomposition \(h=m'n'k\), with integration measure \(dm'\,dn'\,dk\) in this order. The compact subgroup fixes \(\phi\) on the right. In the integral defining the constant term, the factor
\[
(mm')n'(mm')^{-1}
\]
is absorbed by right translation on \(N(F)\backslash N(\mathbf A)\). The normalizing factors then give
\[
\begin{aligned}
C_{R(f)\phi}(m)
&=
\int_{M(F_v)}
\delta_P(m')^{1/2}
\left(\int_{N(F_v)}f(m'n')\,dn'\right)
C_\phi(mm')\,dm'\\
&=R_M(\mathcal S_P f)C_\phi(m).
\end{aligned}
\]

For the normalization in the minimal-parabolic case, see [Haines–Rostami, §9.2, equation (9.2.2)](https://math.umd.edu/~tjh/satake24.pdf#page=12).

Let \(B\subset P\) be a compatible Borel subgroup and \(B_M=B\cap M\). Decomposing the unipotent radical of \(B\) into that of \(B_M\) and \(N\), and multiplying the corresponding modulus characters, gives
\[
\mathcal S_{B_M}^{M}\circ\mathcal S_P^G
=\mathcal S_B^G.
\tag{3.4}
\]

The Satake isomorphisms for \(G\) and \(M\) therefore identify \(\mathcal S_P\) with the inclusion
\[
\mathbf C[X_*(T)]^W
\hookrightarrow
\mathbf C[X_*(T)]^{W_M}.
\tag{3.5}
\]

In particular, \(C\) is an eigenfunction for the image of the spherical Hecke algebra of \(G(F_v)\), with character given by evaluation at \(t_v\).

### 3.2. A polynomial relation for central translation

Let \(T_v\) denote right translation on \(C\) by the central element \(\chi(\varpi_v)\) in the \(v\)-component of \(M(\mathbf A)\).

On \(K_{M,v}\)-fixed functions this is the Hecke operator associated with
\[
1_{\chi(\varpi_v)K_{M,v}}.
\]

Its Levi Satake transform is the monomial \(e^\chi\). In particular there is no additional modulus factor, since the modulus character of \(B_M\) is trivial on \(Z(M)\).

In the group algebra of the cocharacter lattice form the polynomial
\[
D_\chi(X)=
\prod_{\mu\in W\chi}(X-e^\mu).
\]
Its coefficients belong to \(\mathbf C[X_*(T)]^W\), and
\[
D_\chi(e^\chi)=0
\]
in the Levi-invariant group algebra.

Applying the Hecke identities from §3.1 to the coefficients yields
\[
\boxed{
\prod_{\mu\in W\chi}
\bigl(T_v-\mu(t_v)\bigr)C=0.
}
\tag{3.6}
\]

This argument requires no simultaneous diagonalization of the full Levi Hecke algebra.

The polynomial is monic and has nonzero constant coefficient. Both facts will be used in passing from local translations to a global quasicharacter.

### 3.3. Extracting one global Hecke quasicharacter

The cocharacter \(\chi\) gives a continuous action of \(C_F\) on \(C([M])\) by
\[
(U(a)C)(m)=C(m\chi(a)).
\]
The action factors through the idele classes because \(\chi(F^\times)\subset Z(M)(F)\).

Equip \(C([M])\) with the compact-open topology. Translation of a fixed continuous function is continuous for this topology.

Let
\[
C_F^1=\ker\bigl(|\cdot|_{\mathbf A}:C_F\to\mathbf R_{>0}\bigr).
\]
This is a compact abelian group. For its characters \(\xi\), form the projections
\[
C_\xi(m)=
\int_{C_F^1}
\overline{\xi(a)}\,C(m\chi(a))\,da
\tag{3.7}
\]
using probability Haar measure.

Since \(C(1)\ne0\), Fourier uniqueness on \(C_F^1\) implies that \(C_\xi(1)\ne0\) for at least one \(\xi\). Fix such a projection.

All the central translations commute. Hence (3.6) holds with \(C_\xi\) in place of \(C\), and
\[
U(a)C_\xi=\xi(a)C_\xi
\qquad(a\in C_F^1).
\]

Choose two retained good places \(v,w\) lying over different rational primes. Set
\[
V=\operatorname{span}_{\mathbf C}
\{T_v^aT_w^bC_\xi:a,b\in\mathbf Z\}.
\]

Because both annihilating polynomials are monic with nonzero constant term, positive and negative powers reduce to a bounded range. Thus
\[
0<\dim V\leq |W\chi|^2.
\tag{3.8}
\]

The group \(C_F^1\) acts on \(V\) through \(\xi\), and \(V\) is stable under both selected translations and their inverses.

The norm induces a topological isomorphism
\[
C_F/C_F^1\simeq\mathbf R_{>0}.
\]
The uniformizer ideles at \(v,w\) have norms \(q_v^{-1},q_w^{-1}\). Their logarithms have irrational ratio because \(v,w\) lie over distinct rational primes. They therefore generate a dense subgroup of the norm quotient.

It follows that
\[
C_F^1\langle\varpi_v,\varpi_w\rangle
\]
is dense in \(C_F\).

Finite-dimensional subspaces of \(C([M])\) are closed. Continuity of the translation action consequently implies that \(V\) is stable under all of \(C_F\).

The resulting commuting family of invertible operators on the nonzero finite-dimensional complex vector space \(V\) has a common eigenvector \(C_0\). Write
\[
U(a)C_0=\eta(a)C_0.
\tag{3.9}
\]
The eigenvalue function is multiplicative. Evaluating at any \(m\) for which \(C_0(m)\ne0\) proves its continuity. Thus \(\eta\) is a global Hecke quasicharacter.

At every retained good place \(u\),
\[
\chi(\mathcal O_u^\times)\subset K_{M,u},
\]
which fixes \(C\) and all of \(V\). Consequently \(\eta_u\) is unramified there.

Finally, every identity (3.6) holds on \(V\), since its operators commute with both chosen translations and the compact projection. Applying it to \(C_0\) gives
\[
z_v:=\eta_v(\varpi_v)\in
\{\mu(t_v):\mu\in W\chi\}.
\tag{3.10}
\]

The selected weight may depend on the place. At a fixed place it works for every positive power. Hence
\[
P_\chi(t_v^k,z_v^k)=0
\qquad(k\geq1).
\tag{3.11}
\]

The construction of \(\eta\) uses neither square-integrability of the original automorphic function nor a spectral decomposition of its constant term.

### 3.4. Independence of twisted cuspidal constituents

Since \(P_\chi\) divides \(A_\chi\), equation (3.11) implies
\[
0=A_\chi(t_v^k,z_v^k)
=\sum_{R,j}c_{\chi,R,j}
z_v^{jk}\operatorname{tr}R(t_v)^k
\tag{3.12}
\]
for every \(k\geq1\) outside a fixed finite exceptional set.

If
\[
\Pi_R=\boxplus_a\pi_{R,a},
\]
normalized unramified induction gives
\[
\operatorname{tr}R(t_v)^k=
\sum_a\operatorname{tr}s_v(\pi_{R,a})^k.
\tag{3.13}
\]
Here \(s_v(\pi_{R,a})\) denotes a matrix representative of the unramified Satake class.

An unramified character twist multiplies its Satake matrix by the corresponding character value. Thus (3.12) becomes
\[
\sum_{R,j,a}c_{\chi,R,j}
\operatorname{tr}
\left(
s_v\bigl(\pi_{R,a}\otimes(\eta^j\circ\det)\bigr)^k
\right)=0.
\tag{3.14}
\]

Group together identical global cuspidal classes, including coincidences arising from self-twists or from different pairs \((R,j)\).

[Jacquet–Shalika, *On Euler Products and the Classification of Automorphic Forms II*, Theorem 4.2, pp. 806–807](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=31), proves linear independence of these power-trace functions across all general linear degrees. Its hypotheses require all positive powers outside a common finite set. Both conditions hold here.

The theorem allows norm twists of unitary cuspidal representations. In particular, the quasicharacter \(\eta\) need not be unitary. The direct-sum Satake description used in (3.13) also appears explicitly in the proof of [Theorem 4.4, p. 809](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=34).

Every aggregate coefficient in (3.14) must therefore vanish. This is precisely (2.2), completing the proof of Theorem 2.1. \(\square\)

### Remark 3.1. Strength of the obstruction

For \(A_\chi=P_\chi\) or \(Q_\chi\), the signed identity (2.2) is equivalent to the existence of a global quasicharacter satisfying (3.10) almost everywhere.

Indeed, the forward implication follows by evaluating unramified traces at \(k=1\). Both factors defining \(Q_\chi\) have the same zero locus on \(\widehat T\times\mathbf G_m\). The reverse implication is the power-trace argument above.

The existence of such a quasicharacter remains only a necessary condition for a nonzero constant term. The argument does not construct an Eisenstein series or any other noncuspidal automorphic form from it.

## 4. Worked example: split \(\mathrm{SO}_5\)

Let \(G=\mathrm{SO}_5\) be split, with dual group
\[
D=\mathrm{Sp}_4(\mathbf C).
\]

Write \(V\) for the four-dimensional defining representation and put
\[
U=\bigwedge\nolimits_0^2 V,\qquad
A=\bigwedge\nolimits^2 U.
\]
These have dimensions \(5\) and \(10\), respectively. The representation \(A\) is the adjoint representation.

Choose the split torus of \(G\) in the form
\[
\operatorname{diag}(a,b,1,b^{-1},a^{-1}),
\]
with simple roots \(e_1-e_2,e_2\).

The two maximal parabolics stabilize an isotropic line and an isotropic plane. Choose the respective central cocharacters
\[
\chi_1=(1,0),\qquad \chi_2=(1,1).
\]

Their Weyl orbits are
\[
W\chi_1=\{\pm e_1,\pm e_2\},
\]
and
\[
W\chi_2=\{\pm e_1\pm e_2\}.
\]

The first orbit is the weight multiset of \(V\). The second consists of the four nonzero weights of \(U\), whose remaining weight is zero with multiplicity one.

Use the unsquared polynomials \(P_{\chi_i}\), and set \(u=z^{-1}\). In the following formulas the representation symbols also denote their characters.

Since \(\bigwedge^2 V=\mathbf1\oplus U\), the first polynomial is
\[
P_{\chi_1}
=1-Vu+(1+U)u^2-Vu^3+u^4.
\tag{4.1}
\]

For the second,
\[
P_{\chi_2}
=\frac{\det(1-uU)}{1-u}
=1+(1-U)u+(1-U+A)u^2+(1-U)u^3+u^4.
\tag{4.2}
\]

Suppose the prescribed Satake classes admit isobaric companions
\[
\Pi_V\text{ on }\mathrm{GL}_4,\qquad
\Pi_U\text{ on }\mathrm{GL}_5,\qquad
\Pi_A\text{ on }\mathrm{GL}_{10}.
\]
The trivial representation has its evident trivial \(\mathrm{GL}_1\) companion.

Applying Corollary 2.2 in degree one gives the following explicit necessary conditions for nonzero constant terms.

| Parabolic | Necessary vanishing |
|---|---|
| Isotropic line | \(3-2m_1(\Pi_V)+m_1(\Pi_U)=0\) |
| Isotropic plane | \(5-3m_1(\Pi_U)+m_1(\Pi_A)=0\) |

### Corollary 4.1

If
\[
m_1(\Pi_V)\leq1,\qquad m_1(\Pi_U)\leq1,
\]
then every automorphic eigenfunction on split \(\mathrm{SO}_5\) with the prescribed good Satake parameters is cuspidal.

**Proof.** The first obstruction is at least \(1\), and the second is at least \(2\). Both constant terms vanish. \(\square\)

In particular, the conclusion holds if the degree-four and degree-five companions are cuspidal, assuming existence of the degree-ten isobaric companion. The degree-ten companion need not be cuspidal.

As a consistency check, a parameter whose three companions are entirely sums of Hecke characters gives multiplicities \(4,5,10\). Both displayed expressions then vanish, as expected for the toral case.

This example uses \(P_\chi\) directly to minimize the required list of companions. The nonnegative integral formula in the next section uses \(Q_\chi\), whose character expansion generally involves additional representations.

## 5. Conditional arithmetic positivity

Continue to suppose that \(G\) is split. Fix an identification
\[
\overline{\mathbf Q}_\ell\simeq\mathbf C.
\]

Suppose the prescribed classes arise from a continuous geometric semisimple parameter
\[
\rho:\Gamma_F\longrightarrow D(\overline{\mathbf Q}_\ell),
\]
and let \(H\subset D\) denote its algebraic monodromy group after scalar identification. Write
\[
H'=\overline{[H,H]}^{\,\mathrm{Zar}}.
\]

Assume the relevant general linear reciprocity and irreducibility–cuspidality statements in the classical mathematical sense. More precisely, for every \(R\) used in the finite expansion of \(Q_\chi\), assume that the irreducible constituents of \(R\circ\rho\) have cuspidal general linear companions with the required normalized unramified parameters.

The intended arithmetic input is the general linear correspondence described in the [pinned `gln` statement, lines 23712–23730](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23712-L23730). This section is conditional on that interpretation.

### Proposition 5.1

For every representation \(R\) occurring in the finite expansion,
\[
m_1(\Pi_R)=\dim R^{H'}.
\tag{5.1}
\]

**Proof.** Decompose \(R\circ\rho\) into irreducible constituents. By hypothesis their cuspidal companions have isobaric sum with the same good Satake classes as \(\Pi_R\). General linear uniqueness identifies the cuspidal supports with multiplicity.

The Zariski density of the image of \(\rho\) in \(H\) identifies the invariant-subspace decompositions for the image and for \(H\).

Every one-dimensional \(H\)-constituent is trivial on \(H'\). Conversely, the \(H'\)-fixed subspace is a semisimple representation of the commutative algebraic group \(H/H'\), and therefore a sum of one-dimensional constituents. This proves (5.1). \(\square\)

### Theorem 5.2. Monodromy integral

Use \(A_\chi=Q_\chi\) in (2.1). Let \(K_{H'}\) be a maximal compact subgroup of the complex reductive group \(H'\), chosen inside a compact form of \(D\), and give it probability Haar measure.

Then
\[
\boxed{
B_\chi
=\int_{K_{H'}}|P_\chi(k,1)|^2\,dk.
}
\tag{5.2}
\]

Here the Weyl-invariant torus polynomial is evaluated on the semisimple conjugacy class of \(k\).

**Proof.** Compact character integration and Zariski density of the maximal compact subgroup give
\[
\dim R^{H'}=\int_{K_{H'}}\operatorname{tr}R(k)\,dk.
\]
Therefore
\[
\begin{aligned}
B_\chi
&=\sum_{R,j}c_{\chi,R,j}\dim R^{H'}\\
&=\int_{K_{H'}}Q_\chi(k,1)\,dk.
\end{aligned}
\]
On a compact torus the values of algebraic weights have absolute value one. Consequently
\[
P_\chi(k^{-1},1)=\overline{P_\chi(k,1)}.
\]
The definition of \(Q_\chi\) now gives (5.2). \(\square\)

In particular, \(B_\chi\) is a nonnegative integer. It is positive precisely when some element of \(K_{H'}\) has torus representative \(t\) satisfying
\[
\mu(t)\ne1
\qquad\text{for every }\mu\in W\chi.
\tag{5.3}
\]

### Corollary 5.3. Full derived rank

Suppose \(H'\) contains a maximal torus of \(D_{\mathrm{der}}\). Then every automorphic eigenfunction with the prescribed good Satake parameters is cuspidal.

**Proof.** Conjugate the maximal torus in question into \(\widehat T\). Every weight in \(W\chi\) restricts nontrivially to it. The union of their kernels is a finite union of proper closed subsets of the torus, so it cannot cover the torus.

Thus \(P_\chi(\,\cdot\,,1)\) does not vanish identically on \(H'\). Zariski density of \(K_{H'}\) and continuity give \(B_\chi>0\).

Apply this argument to every maximal proper parabolic, and invoke Corollary 2.3. \(\square\)

This includes the case in which the algebraic monodromy contains \(D_{\mathrm{der}}\).

The arithmetic argument requires neither a temperedness bound nor a description of the noncuspidal spectrum of \(G\).

## 6. A powered criterion for nonsplit groups

Now let \(G/F\) be an arbitrary connected reductive group. Let \(\Gamma\) be a finite quotient through which the pinned Galois action on \(D\) factors, and write
\[
\mathcal D=D\rtimes\Gamma,\qquad e=\exp(\Gamma).
\]

Work outside a finite exceptional set where \(G\) is unramified and quasi-split, the chosen level is hyperspecial, and the splitting data are unramified.

Fix representatives of the rational conjugacy classes of maximal proper \(F\)-parabolic subgroups. If there are no proper \(F\)-parabolic subgroups, the cuspidality condition is automatic.

### 6.1. A rational cocharacter and its relative orbit

For each \(P=MN\), choose an \(F\)-defined cocharacter
\[
\chi:\mathbf G_m\longrightarrow Z(M)
\]
noncentral in \(G\).

One available choice is the sum of the absolute coroots corresponding to the roots of \(N\),
\[
\chi=2\rho_G^\vee-2\rho_M^\vee.
\tag{6.1}
\]

Indeed, after choosing compatible positive systems, this cocharacter pairs trivially with the simple roots of the Levi and positively with the omitted simple roots. It is invariant under the Levi Weyl group and under the pinned action preserving the rational parabolic type. It therefore defines the required rational split central direction.

Use this single global cocharacter at every good place.

At such a place write the Satake class as
\[
g_v=t_v\rtimes\gamma_v,
\qquad t_v\in\widehat T.
\]

The unramified Satake quotient is described by
\[
\widehat T/(1-\gamma_v)\widehat T
\quad\text{modulo }W^{\gamma_v}.
\]
Its character lattice is \(X_*(T)^{\gamma_v}\). See [Haines, Proposition 3.0.1](https://math.umd.edu/~tjh/Satake_parameters_v2.pdf#page=3) and [Proposition 6.0.1 and Theorem 6.0.2](https://math.umd.edu/~tjh/Satake_parameters_v2.pdf#page=10).

The argument of §3.2 in the relative Satake algebra gives the exact local relation
\[
\boxed{
\prod_{\mu\in W^{\gamma_v}\chi}
\bigl(T_v-\mu(t_v)\bigr)C=0.
}
\tag{6.2}
\]

The relative orbit can vary with \(v\). Its size is bounded by \(|W\chi|\), and its weights are \(\gamma_v\)-fixed.

The argument of §3.3 still applies, producing one global Hecke quasicharacter \(\eta\) with
\[
z_v=\eta_v(\varpi_v)=\mu_v(t_v)
\quad\text{for some }\mu_v\in W^{\gamma_v}\chi.
\tag{6.3}
\]

### 6.2. Passing to the connected dual group by powers

Use the absolute Weyl-orbit polynomial
\[
P_\chi(t,z)=\prod_{\mu\in W\chi}(1-\mu(t)z^{-1}).
\]

Since \(g^e\in D\) for every \(g\in\mathcal D\), define
\[
Q_{\mathcal D,\chi}(g,z)
=P_\chi(g^e,z^e)P_\chi(g^{-e},z^{-e}).
\tag{6.4}
\]

For \(g=t\rtimes\gamma\),
\[
g^e=\prod_{a=0}^{e-1}\gamma^a(t).
\]
Thus a \(\gamma\)-fixed weight satisfies
\[
\mu(g^e)=\mu(t)^e.
\tag{6.5}
\]

Apply (6.5) to the selected weight \(\mu_v\) in (6.3). For every \(k\geq1\),
\[
\mu_v(g_v^{ek})=z_v^{ek}.
\]
Consequently
\[
Q_{\mathcal D,\chi}(g_v^k,z_v^k)=0
\qquad(k\geq1).
\tag{6.6}
\]

The use of the relative orbit in (6.2) matters. Formula (6.5) need not hold for an arbitrary member of the absolute Weyl orbit.

### 6.3. Finite expansion on the disconnected dual group

Write
\[
Q_\chi(t,z)=\sum_j A_j(t)z^j,
\]
where \(A_j\) is a virtual algebraic character of \(D\).

The pinned \(\Gamma\)-action preserves \(W\chi\), so every \(A_j\) is \(\Gamma\)-invariant.

For such a virtual character \(A\), finite-index induction from \(D\) to \(\mathcal D\) and the \(e\)-th Adams operation give
\[
\begin{aligned}
\operatorname{tr}
\left(\psi^e\operatorname{Ind}_D^{\mathcal D}A\right)(g)
&=\operatorname{tr}
\left(\operatorname{Ind}_D^{\mathcal D}A\right)(g^e)\\
&=\sum_{\delta\in\Gamma}A(\delta^{-1}g^e\delta)\\
&=|\Gamma|A(g^e).
\end{aligned}
\tag{6.7}
\]

Here \(\psi^e\) is the virtual representation operation defined by the Newton identities, so its character evaluates the original character on the \(e\)-th power.

It follows that
\[
Q_{\mathcal D,\chi}(g,z)
=\sum_{R,j}b_{\chi,R,j}\operatorname{tr}R(g)z^j
\tag{6.8}
\]
is a finite Laurent expansion with rational coefficients in irreducible algebraic characters of \(\mathcal D\).

The required companion hypothesis concerns the irreducible representations of the **disconnected group \(\mathcal D\)** occurring in (6.8). For every such \(R\), require an isobaric general linear companion whose normalized good parameter is \(R(g_v)\).

Companions for representations of the connected component alone do not supply this hypothesis.

### Theorem 6.1. Powered nonsplit criterion

Assume the finite companion hypothesis for (6.8). If a constant term along \(P\) is nonzero, a global Hecke quasicharacter \(\eta\) satisfies
\[
\boxed{
\sum_{R,j}b_{\chi,R,j}
[\Pi_R\otimes(\eta^j\circ\det)]=0.
}
\tag{6.9}
\]

Consequently, if for each maximal proper rational parabolic some twist-orbit aggregate
\[
\sum_{R,j}b_{\chi,R,j}m_{\mathcal O}(\Pi_R)
\]
is nonzero, every automorphic eigenfunction with the prescribed good parameters is cuspidal.

**Proof.** Equation (6.6), expanded using (6.8), supplies the power-trace relation. Apply the argument of §3.4. Jacquet–Shalika linear independence permits rational and indeed complex coefficients. The twist-orbit and degree conclusions follow as before. \(\square\)

If a geometric parameter into \(\mathcal D\) supplies these companions under the arithmetic hypotheses of §5, the same calculation gives
\[
\sum_{R,j}b_{\chi,R,j}m_1(\Pi_R)
=
\int_{K_{H'}}|P_\chi(k^e,1)|^2\,dk.
\tag{6.10}
\]

In particular, the full-derived-rank sufficient condition persists when \(H'\cap D\) contains a maximal torus of \(D_{\mathrm{der}}\), since the power map is surjective on a complex torus.

### 6.4. Normalization check at an inert unitary place

Consider the quasi-split unitary group \(U(4)\) associated to a quadratic extension. For the Siegel parabolic choose the primitive rational central cocharacter
\[
\chi(a)=\operatorname{diag}(a,a,a^{-1},a^{-1}).
\]

The sum of the corresponding absolute positive coroots is \(2\chi\). For the primitive choice,
\[
\delta_P(\chi(a))=|a|_F^8,
\qquad
\delta_P^{-1/2}(\chi(\varpi_v))=q_v^4.
\]

At an inert unramified place, the nontrivial pinned automorphism acts on the diagonal dual torus by
\[
\gamma(t_1,t_2,t_3,t_4)
=(t_4^{-1},t_3^{-1},t_2^{-1},t_1^{-1}).
\]

Put
\[
r_1=t_1/t_4,\qquad r_2=t_2/t_3.
\]
Then
\[
(t\rtimes\gamma)^2
=\operatorname{diag}(r_1,r_2,r_2^{-1},r_1^{-1}).
\]

The relative orbit in (6.2) gives the four permitted eigenvalues
\[
r_1^{\epsilon_1}r_2^{\epsilon_2},
\qquad \epsilon_1,\epsilon_2\in\{1,-1\}.
\]

The absolute Weyl orbit has six members. Its powered polynomial is
\[
P_\chi(g^2,z^2)
=(1-z^{-2})^2
\prod_{\epsilon_1,\epsilon_2=\pm1}
\left(1-r_1^{2\epsilon_1}r_2^{2\epsilon_2}z^{-2}\right).
\]

Every eigenvalue allowed by the relative orbit is a root, as required. For the trivial automorphic representation the normalized parameters give \(r_1=q_v^3\) and \(r_2=q_v\), up to the relative Weyl group. The product \(r_1r_2=q_v^4\) agrees with the normalized constant-term calculation.

The additional factor \((1-z^{-2})^2\) also explains the conservative nature of the powered construction. It can admit \(z=\pm1\) even when neither is a relative-orbit eigenvalue. The resulting obstruction is sufficient for cuspidality, but the powered polynomial does not recover the exact local condition.

## 7. Scope and the remaining existence problem

The finite companion criterion has two logically independent inputs.

1. The required general linear companions must exist, with the stated normalized unramified parameters and cuspidal supports.
2. To deduce actual cuspidal existence, there must also be a nonzero automorphic eigenfunction on \(G\) realizing the prescribed good Satake parameters.

Once these inputs are available, the numerical obstructions of Corollary 2.3 or Theorem 6.1 can establish cuspidality without an additional cuspidal descent theorem.

The second input remains substantive. To state it explicitly, for a finite exceptional set \(S\) let
\[
\mathcal A(G;s,S)=
\left\{
\phi\in\mathcal A(G):
\begin{array}{l}
\phi\text{ is spherical outside }S,\\
R(f_v)\phi=\mathcal S_v(f_v)(s_v)\phi\\
\text{for all }v\notin S,\ f_v\in\mathcal H(G(F_v),K_v)
\end{array}
\right\},
\]
where \(\mathcal A(G)\) denotes the relevant space of automorphic forms.

Under the finite nonvanishing conditions proved above,
\[
\boxed{
\mathcal A(G;s,S)\subseteq\mathcal A_{\mathrm{cusp}}(G).
}
\]

What remains to be established by an independent automorphic construction is
\[
\mathcal A(G;s,S)\ne0
\]
for some finite \(S\).

The companion criterion supplies no such nonvanishing theorem. It also supplies no uniqueness theorem for parameters reconstructed from their general linear images and no assertion about the choice of local packet members.

Its contribution is a finite, representation-theoretic obstruction to every proper constant term of a prospective automorphic realization.

## References

1. T. J. Haines and S. Rostami, [*The Satake isomorphism for special maximal parahoric Hecke algebras*](https://math.umd.edu/~tjh/satake24.pdf), especially §§9–10 and equation (9.2.2).

2. T. J. Haines, [*On Satake parameters for representations with parahoric fixed vectors*](https://math.umd.edu/~tjh/Satake_parameters_v2.pdf), especially Proposition 3.0.1, Proposition 6.0.1 and Theorem 6.0.2.

3. H. Jacquet and J. A. Shalika, [*On Euler Products and the Classification of Automorphic Forms II*](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf), *American Journal of Mathematics* **103** (1981), 777–815, especially §§4.2–4.4.

4. [Pinned `gln` challenge statement, commit `9924a353b78b2920c20fdf585ae0e302d6206451`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23712-L23730). Conditional arithmetic input for §5 and equation (6.10).

This is a paper proof. No downstream Lean verification is claimed.
