# Generic uniqueness for split odd GSpin with a nonsquare multiplier

## Abstract

Let \(F\) be a number field and let \(G_n=\mathrm{GSpin}_{2n+1}\) be split. We give a sufficient condition for a globally generic cuspidal representation of \(G_n(\mathbf A_F)\) to be determined by its central character and its weak defining transfer to \(\mathrm{GL}_{2n}(\mathbf A_F)\).

The condition is computed from the exact supercuspidal support of the general linear transfer at finitely many places. At each finite place where the prescribed central character has no square root, the total degree of the self-paired supercuspidal constituents of odd multiplicity must be at most four. There is no archimedean boundedness or regularity hypothesis.

Together with the descent theorem of Hundley–Sayag, this gives an existence and uniqueness statement for the corresponding symplectic isobaric representations. Under the stated general linear reciprocity and exterior-square compatibility hypotheses, it gives a conditional arithmetic correspondence on the same locus.

An explicit irreducible six-dimensional Artin representation with multiplier the quadratic character of \(\mathbf Q(\sqrt{-7})/\mathbf Q\) illustrates the result for \(\mathrm{GSpin}_7\). The remaining higher-rank problem is isolated as a local injectivity question for generic supercuspidal representations with nonsquare central character.

## 1. Statement

Write
\[
G_n=\mathrm{GSpin}_{2n+1},
\qquad
\widehat G_n=\mathrm{GSp}_{2n}(\mathbf C),
\]
and let
\[
\iota_n:\widehat G_n\hookrightarrow\mathrm{GL}_{2n}(\mathbf C)
\]
be the defining inclusion.

Throughout, transfer means transfer through \(\iota_n\). Its degree is \(2n\).

Fix a unitary Hecke character
\[
\omega:F^\times\backslash\mathbf A_F^\times\longrightarrow\mathbf C^\times
\]
and a unitary isobaric automorphic representation \(\Pi\) of \(\mathrm{GL}_{2n}(\mathbf A_F)\).

Fix compatible Whittaker data. For split odd GSpin the center is \(\mathbf G_m\), and Hilbert 90 gives surjectivity onto the adjoint group on local and rational points. In particular, the choice of generic character introduces no additional orbit ambiguity here.

For every finite place \(v\), let \(S_v\) be the multiset of irreducible supercuspidal representations in the supercuspidal support of \(\Pi_v\), with the normalization of parabolic induction fixed to be normalized induction. We retain the actual characters and real exponents. We do not pass to inertial equivalence.

For an irreducible supercuspidal representation \(\rho\) of \(\mathrm{GL}_b(F_v)\), set
\[
\rho^\ast=\rho^\vee\otimes(\omega_v\circ\det),
\qquad
\deg\rho=b.
\]
Write \(m_v(\rho)\) for its multiplicity in \(S_v\). Define
\[
D_v=
\left\{
\rho\in S_v:
\rho\simeq\rho^\ast,\quad
m_v(\rho)\equiv1\pmod2
\right\},
\qquad
d_v=\sum_{\rho\in D_v}\deg\rho,
\tag{1}
\]
where each isomorphism class in \(D_v\) is counted once.

### Theorem 1. Generic uniqueness with prescribed multiplier

Suppose that
\[
\boxed{
d_v\leq4
\quad\text{for every finite place }v
\text{ with }\omega_v(-1)=-1.
}
\tag{2}
\]

Then there is at most one isomorphism class of globally generic cuspidal automorphic representations \(\pi\) of \(G_n(\mathbf A_F)\) satisfying both of the following conditions.

1. The central character of \(\pi\) is \(\omega\).
2. The weak defining transfer of \(\pi\) is \(\Pi\).

Suppose in addition that
\[
\Pi=\Pi_1\boxplus\cdots\boxplus\Pi_t,
\]
where the \(\Pi_i\) are pairwise inequivalent unitary cuspidal representations of \(\mathrm{GL}_{2n_i}(\mathbf A_F)\), with
\[
\sum_i n_i=n,
\]
and for every \(i\),
\[
L^S(s,\Pi_i,\wedge^2\otimes\omega^{-1})
\]
has a pole at \(s=1\), for a sufficiently large finite set \(S\) of places.

Then there exists exactly one such isomorphism class \(\pi\).

The same conclusions hold in the essentially unitary normalization after simultaneous norm twisting as specified in §2.

The condition involves only finitely many places, since an unramified character is trivial on \(-1\).

### Corollary 2. The first rank beyond \(\mathrm{GSp}_4\)

Let \(n=3\). Suppose that \((\Pi,\omega)\) occurs as the defining transfer and central character of a globally generic cuspidal representation of \(\mathrm{GSpin}_7(\mathbf A_F)\).

At every finite place \(v\),
\[
d_v=6
\quad\Longleftrightarrow\quad
\pi_v\text{ is supercuspidal}.
\]

Consequently, uniqueness holds whenever \(\pi_v\) is nonsupercuspidal at every finite place with \(\omega_v(-1)=-1\).

Equivalently, one may check condition (2) entirely on the general linear side.

Theorem 1 concerns isomorphism classes of globally generic cuspidal representations. It makes no assertion about their multiplicities in the automorphic spectrum or about nongeneric members of packets.

## 2. Normalizations and global inputs

### 2.1. The Clifford norm

Use the root coordinates of [Asgari–Shahidi, Definition 2.1 and Propositions 2.2–2.3](https://arxiv.org/pdf/math/0411035#page=6), with the scalar convention
\[
e_0^\vee(z)=z\in Z(G_n).
\]

The simple coroots of the odd group are
\[
e_i^\vee-e_{i+1}^\vee
\quad(1\leq i<n),
\qquad
2e_n^\vee-e_0^\vee.
\]

The primitive rational character annihilating these coroots and positive on the specified central coordinate is
\[
N_n=2e_0+\sum_{i=1}^n e_i.
\]

This is the Clifford norm in our convention. In particular,
\[
N_n(z)=z^2,
\qquad
\widehat N_n(t)=tI_{2n}.
\]

Thus twisting a representation of \(G_n\) by \(\eta\circ N_n\) changes its central character and defining transfer according to
\[
(\omega,\Pi)\longmapsto
\bigl(\omega\eta^2,\Pi\otimes\eta\bigr),
\tag{3}
\]
where a character on a general linear group is composed with the determinant.

The formula for weak transfer follows immediately on unramified parameters. The associated torus coordinates are given explicitly in [Asgari–Shahidi, equations (60)–(64)](https://arxiv.org/pdf/math/0411035#page=37).

We use scalar-preserving exceptional isomorphisms
\[
G_1\simeq\mathrm{GL}_2,
\qquad
G_2\simeq\mathrm{GSp}_4.
\]
Under these identifications, \(N_1\) is the determinant and \(N_2\) is the symplectic similitude.

For the essentially unitary version of Theorem 1, choose \(a\in\mathbf R\) so that
\[
\Pi^\circ=\Pi\otimes|\det|^a,
\qquad
\omega^\circ=\omega|\cdot|^{2a}
\]
are in the unitary normalization. Apply the unitary statement to \((\Pi^\circ,\omega^\circ)\) and twist the resulting GSpin representation by \(|N_n|^{-a}\).

The parity test is unchanged, since
\[
(\rho|\det|^a)^{\ast,\omega^\circ}
=
\rho^{\ast,\omega}|\det|^a.
\]
Also \(\omega_v^\circ(-1)=\omega_v(-1)\).

### 2.2. Transfer and descent

We use the following established global results.

First, a globally generic cuspidal representation \(\pi\) of split odd GSpin with unitary central character \(\omega\) has a unique general linear transfer \(\Pi\). Its cuspidal constituents are pairwise inequivalent, unitary and of even degree, with the twisted exterior-square poles in Theorem 1. Moreover,
\[
\Pi\simeq\Pi^\vee\otimes\omega,
\qquad
\omega_\Pi=\omega^n.
\]

The transfer agrees with composition of local Langlands parameters by \(\iota_n\) at every archimedean place. At each finite place \(v\), its component is generic and satisfies
\[
\gamma(s,\tau\times\pi_v,\psi_v)
=
\gamma(s,\tau\times\Pi_v,\psi_v)
\tag{4}
\]
for every supercuspidal general linear twist \(\tau\).

For these assertions see [Asgari–Shahidi, *Generic Transfer for General Spin Groups*, Theorem 1.1](https://arxiv.org/pdf/math/0411035#page=3), and [*Image of Functoriality for General Spin Groups*, Theorem 4.26 and Proposition 5.1, pp. 19–21](https://math.okstate.edu/people/asgari/Files/gspin21.pdf#page=19). The first step in the proof of Proposition 5.1 gives precisely the comparison (4).

If a proposed weak transfer is already given, general linear strong multiplicity one identifies it with this transfer, including its ramified and archimedean components. We use the isobaric form of [Jacquet–Shalika, Theorem 4.4, p. 809](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=34).

Second, [Hundley–Sayag, Theorem 9.2.1](https://arxiv.org/pdf/1110.6788#page=27) gives a nonzero cuspidal descent supporting a nonzero Whittaker integral under the pole hypotheses of Theorem 1. Every irreducible automorphic constituent of the descent has the prescribed central character and weak defining transfer. In particular, at least one globally generic cuspidal constituent exists.

In the notation of Hundley–Sayag the cuspidal blocks are \(\overline\omega\)-symplectic. For unitary \(\omega\), this means precisely the exterior-square twist by \(\omega^{-1}\) used above. Their [Definition 2.2 and Remark 2.2.2](https://arxiv.org/pdf/1110.6788#page=9) also explain the equivalence of the partial and completed pole conditions.

These results prove the existence assertion of Theorem 1 without any square-root hypothesis. The remaining task is to prove uniqueness on the GSpin side.

## 3. Recovering the local supercuspidal support

Fix a finite place \(v\) and abbreviate
\[
k=F_v,\qquad \nu=|\det|_k.
\]

Let \(\pi_v\) be a local component of a globally generic cuspidal representation as in Theorem 1.

Choose a supercuspidal support for \(\pi_v\) of the form
\[
\rho_1\otimes\cdots\otimes\rho_a\otimes\sigma
\]
on a standard Levi subgroup
\[
M\simeq
\mathrm{GL}_{b_1}\times\cdots\times
\mathrm{GL}_{b_a}\times G_m,
\qquad
\sum_{i=1}^a b_i+m=n.
\tag{5}
\]

The \(\rho_i\) are irreducible supercuspidal representations, with their exponents retained.

For \(m>0\), the representation \(\sigma\) is generic supercuspidal. Indeed, genericity of a constituent implies genericity of the inducing data by [Rodier, Théorème 7(ii)](https://www.normalesup.org/~rodier/Whittaker.pdf#page=44).

In these Levi coordinates the scalar center of \(G_n\) lies in the \(G_m\)-factor. Therefore the central character of \(\sigma\) is \(\omega_v\). Since this character is unitary, \(\sigma\) is unitary.

When \(m=0\), use the convention \(G_0=\mathrm{GSpin}_1=\mathrm{GL}_1\). Its character is \(\omega_v\). The residual general linear transfer is then empty.

All residual ranks in (5) are permitted for the odd group, including \(m=1\). This follows from the odd-group Levi description in [Asgari–Shahidi, Proposition 2.2](https://arxiv.org/pdf/math/0411035#page=6).

### Lemma 3. Exact support formula

For \(m>0\), let \(T_m(\sigma)\) denote the generic local defining transfer of the supercuspidal representation \(\sigma\).

Then
\[
S_v
=
\bigsqcup_{i=1}^a
\{\rho_i,\rho_i^\ast\}
\ \sqcup\
S\bigl(T_m(\sigma)\bigr).
\tag{6}
\]

The final multiset is empty for \(m=0\). Otherwise it consists of pairwise inequivalent unitary supercuspidal representations \(\Delta_j\) of even degree satisfying
\[
\Delta_j^\vee\otimes\omega_v\simeq\Delta_j,
\qquad
L(s,\Delta_j,\wedge^2\otimes\omega_v^{-1})
\text{ has a pole at }s=0.
\tag{7}
\]

In particular,
\[
\boxed{
D_v=S\bigl(T_m(\sigma)\bigr),
\qquad
d_v=2m.
}
\tag{8}
\]

#### Proof

The local transfer and the description of its supercuspidal constituents in (7) are supplied by Heiermann–Kim, [Theorem 4.2](https://arxiv.org/pdf/1312.6482#page=9) and [Theorem 4.7](https://arxiv.org/pdf/1312.6482#page=11).

By multiplicativity of the Langlands–Shahidi factors,
\[
\gamma(s,\tau\times\pi_v,\psi_v)
=
\gamma(s,\tau\times\sigma,\psi_v)
\prod_{i=1}^a
\gamma(s,\tau\times\rho_i,\psi_v)
\gamma(s,\tau\times\rho_i^\ast,\psi_v).
\tag{9}
\]

For \(m=0\), omit the residual gamma factor entirely. The residual \(\mathrm{GL}_1\) character still supplies \(\omega_v\) in the paired factors.

The relevant formula is [Heiermann–Kim, Example 3.5](https://arxiv.org/pdf/1312.6482#page=7). The positive character twist in
\[
\rho_i^\ast=\rho_i^\vee\otimes\omega_v
\]
and the inverse twist in (7) are consistent with the contragredient convention for the degree-\(2n\) Rankin factor. See [Asgari–Shahidi, equations (5)–(6)](https://arxiv.org/pdf/math/0411035#page=13) and [Heiermann–Kim, Definition 3.1](https://arxiv.org/pdf/1312.6482#page=6).

For a general supercuspidal twist \(\tau=\tau_u\nu^t\), the comparison for unitary supercuspidal twists extends by replacing \(s\) with \(s+t\). The shift and the \(G_0\) convention are also explicit in [Girsch–Kurinczuk, proof of Theorem 6.3, pp. 33–34](https://arxiv.org/pdf/2610.31615#page=33).

We give the support calculation to account for possible cancellations in (9).

For any finite multiset \(S\) of supercuspidal general linear representations, define
\[
g_S(\rho)=
\operatorname{ord}_{s=0}
\prod_{\lambda\in S}
\gamma(s,\rho^\vee\times\lambda,\psi_v),
\]
with positive order denoting a zero.

For a pair of supercuspidal representations the local functional equation gives
\[
\gamma(s,\rho^\vee\times\lambda,\psi_v)
=
\epsilon(s,\rho^\vee\times\lambda,\psi_v)
\frac{L(1-s,\rho\times\lambda^\vee)}
     {L(s,\rho^\vee\times\lambda)}.
\]

The denominator has a simple pole at \(s=0\) precisely when \(\lambda\simeq\rho\). The numerator has a simple pole there precisely when \(\lambda\simeq\rho\nu\). These statements also follow from the general linear local Langlands correspondence, Frobenius semisimplicity and Schur's lemma applied to the corresponding Weil Hom spaces.

The epsilon factor is nonzero at \(s=0\). Consequently,
\[
g_S(\rho)=m_S(\rho)-m_S(\rho\nu).
\tag{10}
\]

General linear multiplicativity on the exact supercuspidal support is recalled in [Jiang–Soudry, Proposition 3.1 and equation (3.7)](https://annals.math.princeton.edu/wp-content/uploads/annals-v157-n3-p02.pdf#page=33).

Equation (10) admits the explicit inverse
\[
m_S(\rho)=\sum_{j\geq0}g_S(\rho\nu^j).
\tag{11}
\]

The sum terminates because \(S\) is finite and the positive real norm twists of a fixed supercuspidal representation are distinct.

For example, the multiset \(\{\rho,\rho\nu\}\) contributes zero order at \(\rho\) and order one at \(\rho\nu\). Formula (11) recovers both multiplicities.

Apply (11) to the gamma-factor comparison (4), the multiplicative expression (9), and the defining comparison for \(T_m(\sigma)\). This proves (6), including in cases where the general linear transfer has nonzero monodromy. The calculation recovers the support with its actual exponents. Recovering monodromy from a support alone would require further information.

For an independent formulation of the support identity, see [Girsch–Kurinczuk, Lemma 6.7](https://arxiv.org/pdf/2610.31615#page=36).

Finally, every two-element orbit of \(\rho\mapsto\rho^\ast\) receives equal multiplicities from the paired terms of (6). At a fixed point, a paired term contributes twice. Each residual constituent in (7) is fixed and occurs exactly once in the residual multiset.

It follows that the fixed points of odd multiplicity are precisely the residual constituents. This remains true when a residual constituent also occurs among the paired inducing factors.

Their total degree is \(2m\), proving (8). \(\square\)

### Lemma 4. Recovery of the inducing orbit

Once the isomorphism class of \(\sigma\) is known, the pair \((\Pi_v,\omega_v)\) determines the supercuspidal support of \(\pi_v\) up to the GSpin Weyl action. It therefore determines the isomorphism class of the generic representation \(\pi_v\).

#### Proof

Remove one copy of each element of \(D_v\) from \(S_v\).

For a two-element orbit \(\{\rho,\rho^\ast\}\), the remaining multiplicities are equal. They prescribe precisely that many inducing blocks, each chosen from the two members of the orbit. For a fixed point \(\rho=\rho^\ast\), the remaining multiplicity is even and prescribes half as many inducing blocks.

The remaining choices are permutations and independent replacements of a block \(\rho_i\) by \(\rho_i^\ast\).

To identify the Weyl action, observe that the short-root reflection in the coordinates of §2 sends
\[
e_i^\vee\longmapsto e_0^\vee-e_i^\vee
\]
and leaves the other cocharacters unchanged.

Reflecting all coordinates belonging to one general linear block therefore acts on that block and the residual group, up to inner conjugacy, by
\[
(A,g)\longmapsto
\left({}^{t}A^{-1},\,e_0^\vee(\det A)g\right).
\]

The action replaces the inducing factor by
\[
\rho_i^\vee\otimes(\omega_v\circ\det)
\]
and leaves \(\sigma\) unchanged. The block reflections are independent. This agrees with [Asgari–Cogdell–Shahidi, Lemma 4.17](https://arxiv.org/pdf/1412.6191#page=14).

Weyl-associate supercuspidal inducing data give the same Jordan–Hölder constituents by [Bernstein–Zelevinsky, Theorem 2.9(a)](https://www.numdam.org/article/ASENS_1977_4_10_4_441_0.pdf#page=9).

Finally, [Rodier, Théorème 7(i)–(ii)](https://www.normalesup.org/~rodier/Whittaker.pdf#page=44) gives exactly one generic constituent, with multiplicity one, for the generic inducing data in question.

This argument applies even when normalized parabolic induction is reducible. \(\square\)

## 4. Identifying the residual supercuspidal representation

We now treat the two situations required by Theorem 1.

### 4.1. The defining representation and the multiplier

We first record a linear algebra observation that will also be used at the archimedean places.

### Lemma 5. Similitude conjugacy

Let \(H\) be a group and let
\[
\phi_1,\phi_2:H\longrightarrow\mathrm{GSp}_{2m}(\mathbf C)
\]
have the same similitude character.

If their defining representations are isomorphic as \(\mathrm{GL}_{2m}(\mathbf C)\)-representations of \(H\), then \(\phi_1\) and \(\phi_2\) are conjugate in \(\mathrm{GSp}_{2m}(\mathbf C)\).

#### Proof

Let \(B\) be the fixed alternating form, and let \(C\) intertwine the two defining representations.

Transport the second form to the first representation space:
\[
B_2(x,y)=B(Cx,Cy).
\]

There is a unique invertible operator \(A\) such that
\[
B_2(x,y)=B(Ax,y).
\]

The equality of similitude characters implies that \(A\) commutes with \(\phi_1(H)\). Alternation of the two forms implies that \(A\) is self-adjoint relative to \(B\).

Since \(A\) is invertible over \(\mathbf C\), there exists a polynomial \(p\) for which
\[
S=p(A),\qquad S^2=A.
\]
One obtains \(p\) by choosing a square root at each nonzero eigenvalue and interpolating the finite Taylor expansions on the generalized eigenspaces.

Then \(S\) commutes with \(\phi_1(H)\), is self-adjoint relative to \(B\), and satisfies
\[
B_2(x,y)=B(Sx,Sy).
\]

The intertwiner \(CS^{-1}\) preserves \(B\), proving the claim. \(\square\)

The proof works simultaneously for the entire parameter image. In particular, it applies to the Weil–Deligne group with its Deligne \(\mathrm{SL}_2\), as well as to the real and complex Weil groups.

### 4.2. Residual degree at most four

Suppose that \(d_v\leq4\).

By Lemma 3, the residual rank satisfies \(m\leq2\).

For \(m=0\), the residual datum is the prescribed character \(\omega_v\).

For \(m=1\), the scalar-preserving identification \(G_1\simeq\mathrm{GL}_2\) identifies the defining transfer with the identity. The residual representation is therefore determined.

For \(m=2\), use the scalar-preserving identification
\[
\mathrm{GSpin}_5
\simeq
(\mathbf G_m\times\mathrm{Sp}_4)/\mu_2
\simeq
\mathrm{GSp}_4,
\qquad
[z,g]\longmapsto zg.
\]

Suppose that \(\sigma_1,\sigma_2\) are generic supercuspidal residual representations with the same central character and defining transfer.

By [Gan–Takeda, Main Theorem (iii), (v), (vii)](https://annals.math.princeton.edu/wp-content/uploads/annals-v173-n3-p12-p.pdf#page=2), their local parameters have the prescribed similitude, and their four-dimensional defining parameters have equal Artin gamma factors against all supercuspidal general linear twists.

Here the degree-four representation is called *spin* in Gan–Takeda. Their degree-five representation is called *standard*. The factor required in this proof is the one in [Gan–Takeda, §4, Table 1(a)](https://annals.math.princeton.edu/wp-content/uploads/annals-v173-n3-p12-p.pdf#page=14), with \(r_1=\mathrm{spin}^\vee\boxtimes\mathrm{std}\) and the contragredient GSpin inducing datum.

The degree-four parameters are essentially tempered. Their general linear partners are generic and have the same central character \(\omega_v^2\). The general linear local converse theorem identifies these partners. One may equivalently use the support recovery (10)–(11) and uniqueness of the generic general linear constituent.

Lemma 5, or [Gan–Takeda, Lemma 6.1](https://annals.math.princeton.edu/wp-content/uploads/annals-v173-n3-p12-p.pdf#page=19), identifies their full similitude parameters.

The common packet has at most one generic representation by the Gan–Takeda Main Theorem (ii) and (vii). Hence
\[
\sigma_1\simeq\sigma_2.
\]

This proves the required local injectivity for residual degree at most four, with no square-root condition.

### 4.3. Arbitrary residual rank with a local square root

We next suppose that
\[
\omega_v(-1)=1.
\]

For any finite extension \(k/\mathbf Q_p\) and smooth unitary character \(\omega_k\) of \(k^\times\),
\[
\omega_k=\eta^2
\text{ for a smooth unitary character }\eta
\quad\Longleftrightarrow\quad
\omega_k(-1)=1.
\tag{12}
\]

Necessity is immediate. For sufficiency, define
\[
k^{\times2}\longrightarrow\mathbf C^\times,
\qquad
x^2\longmapsto\omega_k(x).
\]

The condition on \(-1\) makes this well-defined. It is a continuous unitary character of the open finite-index subgroup \(k^{\times2}\). Extend it to a unitary character \(\eta\) of \(k^\times\). The extension is smooth and satisfies \(\eta^2=\omega_k\).

This also works at dyadic places.

Choose such an \(\eta\). For a residual generic supercuspidal representation \(\sigma\) of \(G_m(k)\), the twist
\[
\sigma\otimes(\eta^{-1}\circ N_m)
\]
has trivial central character and descends to a generic supercuspidal representation \(\bar\sigma\) of split \(\mathrm{SO}_{2m+1}(k)\).

Indeed, the central quotient
\[
1\longrightarrow\mathbf G_m
\longrightarrow G_m
\longrightarrow\mathrm{SO}_{2m+1}
\longrightarrow1
\]
is surjective on \(k\)-points by Hilbert 90. The corresponding unipotent radicals are identified, preserving genericity and the vanishing of proper Jacquet modules.

We claim that
\[
T_m(\sigma)
\simeq
T_{\mathrm{SO}_{2m+1}}(\bar\sigma)\otimes\eta.
\tag{13}
\]

We justify this comparison by globalization, taking care that only a local square root is available.

Choose a number field \(L\) and a finite place \(w\) with \(L_w\simeq k\). Globalize \(\bar\sigma\) to a globally generic cuspidal representation \(\bar\Sigma\) of split \(\mathrm{SO}_{2m+1}(\mathbf A_L)\) as in [Jiang–Soudry, §3.4, equation (3.9) and Theorem 3.3](https://annals.math.princeton.edu/wp-content/uploads/annals-v157-n3-p02.pdf#page=37). The \(w\)-component of its global general linear transfer is \(T_{\mathrm{SO}_{2m+1}}(\bar\sigma)\).

The character \(\eta\) extends to a unitary Hecke character \(\widetilde\eta\) of \(L\). To see this, the natural map
\[
L_w^\times\longrightarrow
C_L=\mathbf A_L^\times/L^\times
\]
is injective, and its composition with the idèle norm is the local absolute value. The preimage of a compact norm interval is compact in \(L_w^\times\). Thus the embedding is proper and its image is closed. The character-extension theorem for locally compact abelian groups gives the required extension.

Auxiliary ramification of \(\widetilde\eta\) is allowed. There is no requirement that \(\widetilde\eta^2\) agree with the original global central character.

Pull back \(\bar\Sigma\) through the central quotient and twist by \(\widetilde\eta\circ N_m\). This gives a globally generic cusp on \(G_m(\mathbf A_L)\) with local component \(\sigma\) at \(w\). Hilbert 90 gives the needed surjectivity on rational and local points, with integral lifts almost everywhere. The identification of unipotent radicals preserves cuspidality and Whittaker integrals. See also [Hundley–Sayag, §11.1](https://arxiv.org/pdf/1110.6788#page=34).

At almost all places the defining transfer of this twisted pullback agrees with the general linear transfer of \(\bar\Sigma\) twisted by \(\widetilde\eta\). Isobaric strong multiplicity one identifies the global general linear representations.

Taking the \(w\)-component and applying Asgari–Shahidi Proposition 5.1 and the local characterization of the supercuspidal transfer proves (13).

Now suppose that \(\sigma_1,\sigma_2\) have the same central character \(\omega_v\) and the same defining transfer. Choose the same local root \(\eta\) for both. Equation (13) gives
\[
T_{\mathrm{SO}_{2m+1}}(\bar\sigma_1)
\simeq
T_{\mathrm{SO}_{2m+1}}(\bar\sigma_2).
\]

By [Jiang–Soudry, Proposition 6.1](https://annals.math.princeton.edu/wp-content/uploads/annals-v157-n3-p02.pdf#page=48), the local transfer of generic supercuspidal representations of split odd special orthogonal groups is injective.

Therefore
\[
\bar\sigma_1\simeq\bar\sigma_2
\quad\text{and hence}\quad
\sigma_1\simeq\sigma_2.
\]

This proves local injectivity in every residual rank whenever the local central character has a square root.

## 5. Archimedean uniqueness and completion of the proof

### 5.1. Real places

Let \(v\) be real. Suppose two globally occurring generic local representations \(\pi_{1,v}\) and \(\pi_{2,v}\) have the same defining transfer \(\Pi_v\) and central character \(\omega_v\).

By archimedean compatibility of Asgari–Shahidi transfer, their defining parameters are isomorphic and their similitude characters agree.

Lemma 5 therefore places the two representations in the same real Langlands packet.

We show that this packet contains at most one representation generic for the fixed Whittaker datum, without assuming boundedness of its parameter.

By the real Langlands classification, the packet consists of Langlands quotients
\[
J_P(\tau\otimes e^\lambda)
\]
for a common standard parabolic \(P=MU\), a common positive real exponent \(\lambda\), and \(\tau\) ranging over one tempered packet of \(M\). The Levi contains the roots on which the real exponent vanishes.

This description is given in [Langlands, *On the Classification of Irreducible Representations of Real Algebraic Groups*, end of §3, pp. 62–63](https://publications.ias.edu/sites/default/files/irred-ps.pdf#page=62).

A nonzero continuous Whittaker functional on a Langlands quotient pulls back to a nonzero Whittaker functional on the corresponding smooth standard module
\[
I_P(\tau\otimes e^\lambda).
\]

Whittaker heredity implies that \(\tau\) is generic for the induced fixed Levi datum. In the opposite-parabolic convention, this is the bijection of Whittaker spaces in [Wallach, Theorem 40](https://arxiv.org/pdf/1705.06787#page=33), valid at arbitrary complex inducing exponents.

Equivalently, one can apply [van den Ban, Lemma 13.4(c), equation (13.4)](https://arxiv.org/pdf/2304.11044#page=89) to distributional Whittaker vectors of the dual induction. Evaluation on the open Bruhat cell gives the required injection into the appropriate Levi Whittaker space. The contragredient and inverse character conventions give the same genericity conclusion.

The quasi-split Levi \(M\) has at most one tempered packet member generic for its fixed datum, by [Shelstad, discussion immediately following Theorem 11.5](https://sites.rutgers.edu/diana-shelstad/wp-content/uploads/sites/189/2019/10/shelstadtempend3.pdf#page=42).

Thus there is at most one possible \(\tau\), and hence at most one generic Langlands quotient in the original packet.

This argument requires neither irreducibility of the standard module nor boundedness of the original parameter.

### 5.2. Complex places

For complex groups, the local Langlands packets are singletons. The common defining parameter and common similitude determine the GSpin parameter by Lemma 5, and hence determine the local representation.

### 5.3. Proof of Theorem 1

Let \(\pi_1,\pi_2\) be globally generic cuspidal representations satisfying the two prescribed conditions.

Their general linear transfers agree at every place by the global comparison in §2.2.

At a finite place \(v\), Lemma 3 recovers the same residual rank and the same residual general linear transfer from \((\Pi_v,\omega_v)\) for both representations.

If \(\omega_v(-1)=1\), §4.3 identifies the residual supercuspidal representations in arbitrary rank.

If \(\omega_v(-1)=-1\), hypothesis (2) gives \(d_v\leq4\). Section 4.2 identifies the residual representations.

Lemma 4 now gives
\[
\pi_{1,v}\simeq\pi_{2,v}
\]
at every finite place.

Sections 5.1 and 5.2 give the same conclusion at every archimedean place.

The restricted tensor products are therefore isomorphic. This proves uniqueness. The descent result of §2.2 proves existence under the stated exterior-square hypotheses. The simultaneous norm twist of §2.1 gives the essentially unitary version. \(\square\)

### 5.4. Proof of Corollary 2

For \(G_3=\mathrm{GSpin}_7\), equation (8) gives
\[
d_v=2m,\qquad 0\leq m\leq3.
\]

Equality \(d_v=6\) holds exactly when \(m=3\). In the support decomposition (5), this is equivalent to the absence of general linear inducing blocks. It is therefore equivalent to supercuspidality of \(\pi_v\).

All other residual ranks satisfy \(d_v\leq4\). The conclusion follows from Theorem 1. \(\square\)

## 6. Conditional arithmetic correspondence

We state separately the general linear inputs needed to interpret the preceding automorphic result arithmetically.

Fix a prime \(\ell\) and an identification
\[
\iota:\overline{\mathbf Q}_\ell\simeq\mathbf C.
\]

Assume classical general linear reciprocity over \(F\) in the ranks used below, with its isobaric, character, twist and exterior-square compatibilities.

More explicitly, assume the following.

1. Absolutely irreducible geometric Galois representations of the indicated ranks correspond to the indicated algebraic cuspidal general linear representations, with uniqueness in both directions.
2. Character reciprocity and the correspondence respect twists, isobaric constituents and exterior squares.
3. For an exterior-square lift, a common central exponent scales by two.
4. The occurrence of a character \(\chi\) in the exterior-square lift of a cuspidal general linear representation \(\Pi\) corresponds to the existence of a nondegenerate alternating form on its irreducible Galois partner with multiplier the Galois character corresponding to \(\chi\).

These are the classical hypotheses used here. Their intended formal counterparts at the upstream pin `9924a353b78b2920c20fdf585ae0e302d6206451` include the [lift and degree-scaling clauses](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Lifts/Statement.lean#L34-L36), [Galois composition compatibility](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Lifts/Statement.lean#L69-L74), and the [sign comparison in `Signs.squares`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Transfers/Statement.lean#L44-L48).

No formal verification of those inputs is undertaken here.

### Theorem 6. Conditional reciprocity on the irreducible locus

Let
\[
r:\Gamma_F\longrightarrow
\mathrm{GL}_{2n}(\overline{\mathbf Q}_\ell)
\]
be absolutely irreducible and geometric, and let
\[
\mu:\Gamma_F\longrightarrow\overline{\mathbf Q}_\ell^\times
\]
be a specified geometric character.

Suppose that \(r\) admits a nondegenerate alternating pairing
\[
B(r(g)x,r(g)y)=\mu(g)B(x,y).
\]

Let \(\Pi\) and \(\chi\) be the general linear and character partners of \(r\) and \(\mu\). Normalize them simultaneously by
\[
\Pi^\circ=\Pi\otimes|\det|^a,
\qquad
\omega=\chi|\cdot|^{2a}
\]
so that both are unitary.

Suppose \((\Pi^\circ,\omega)\) satisfies (2).

Then there exists exactly one isomorphism class of essentially unitary globally generic cuspidal representations of \(G_n(\mathbf A_F)\) with central character \(\chi\) and weak defining transfer \(\Pi\).

Conversely, let \(\pi\) be such a representation whose cuspidal defining transfer and central character belong to the assumed general linear and character reciprocity classes. If its normalized pair satisfies (2), those partners determine an absolutely irreducible geometric \(r\) with the prescribed multiplier \(\mu\), uniquely up to isomorphism.

Thus these two constructions are inverse on the indicated classes.

#### Proof

The alternating form gives an equivariant contraction
\[
\wedge^2r\longrightarrow\mu.
\]

Its inverse bivector gives an equivariant section up to a nonzero scalar. In characteristic zero the resulting contraction scalar is \(n\), up to the sign convention for the bivector. Hence \(\mu\) is a direct summand of \(\wedge^2r\).

By the general linear hypotheses, \(\chi\) occurs in the exterior-square lift of \(\Pi\). After simultaneous unitarization the exterior-square lift of \(\Pi^\circ\), twisted by \(\omega^{-1}\), is unitary isobaric and contains the trivial character.

The resulting partial \(L\)-function has a zeta pole at \(s=1\). The other unitary cuspidal factors cannot cancel this pole, by the nonvanishing theorem in [Jacquet–Shalika, §3.7, p. 804](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=29).

Theorem 1 provides the unique globally generic cusp in the unitary normalization. Untwisting by \(|N_n|^{-a}\) gives the required representation.

Conversely, Asgari–Shahidi transfer gives the exterior-square pole of the normalized cuspidal defining transfer. By the assumed isobaric exterior-square compatibility, the pole at \(1\) forces a trivial constituent of the twisted, unitary exterior-square lift. Indeed, among unitary cuspidal standard \(L\)-functions, a pole there occurs only for the trivial character.

Undoing the normalization yields \(\chi\) as an exterior-square constituent. The assumed sign comparison gives the required alternating pairing on \(r\) with multiplier \(\mu\).

General linear reciprocity identifies \(r\) and \(\mu\) uniquely. Over the algebraically closed coefficient field, Schur's lemma makes the invariant alternating form with this specified multiplier unique up to scalar. Equivalently, the argument of Lemma 5 identifies the corresponding similitude conjugacy class.

Theorem 1 gives uniqueness in the opposite direction. \(\square\)

The same argument applies blockwise to a multiplicity-free direct sum of pairwise inequivalent irreducible geometric representations of even degree, each equipped with the same specified alternating multiplier, provided their general linear partners have a common unitarizing exponent and satisfy the corresponding reciprocity assumptions. The support test is then performed on their full isobaric sum.

### Local scope

At the finite places, Theorem 1 proves the defining gamma-factor comparison (4) and the exact support formula (6). If full general linear local–global compatibility is assumed, the Weil–Deligne parameter of the general linear partner is correspondingly known.

An intrinsic identification with a specified GSpin local Langlands parameter requires a compatible GSpin local correspondence. Such an identification follows in ranks one and two from the usual general linear correspondence and Gan–Takeda. Section 7 proves it directly on the principal-series locus of the example below.

The conditional arithmetic theorem does not assume an unrestricted enhanced local correspondence for higher odd GSpin.

## 7. An irreducible nonsquare example for \(\mathrm{GSpin}_7\)

We construct the example independently of the conditional general linear reciprocity hypotheses of §6.

### Proposition 7

There is an absolutely irreducible, finite-image, six-dimensional geometric Galois representation
\[
R:\Gamma_{\mathbf Q}\longrightarrow
\mathrm{GSp}_6(\overline{\mathbf Q}_\ell)
\]
whose multiplier is the quadratic character \(\omega\) of
\[
\mathbf Q(\sqrt{-7})/\mathbf Q.
\]

Its corresponding cuspidal automorphic induction \(\Pi\) of degree six has a unique globally generic cuspidal descent to split \(\mathrm{GSpin}_7\) with central character \(\omega\).

The multiplier has no square root at \(7\) or at infinity. At every finite place the descent is an irreducible unitary principal series, and its defining local parameter agrees with the local parameter of \(R\).

### 7.1. A cubic ray class character

Let
\[
K=\mathbf Q(\zeta_7),
\qquad
K^+=\mathbf Q(\zeta_7+\zeta_7^{-1}),
\qquad
\operatorname{Gal}(K/\mathbf Q)\simeq C_6.
\]

Write \(c\) for complex conjugation.

The field \(K\) has discriminant of absolute value \(7^5\). Its Minkowski bound is
\[
\left(\frac4\pi\right)^3
\frac{6!}{6^6}\sqrt{7^5}
=4.129528\ldots.
\]

The orders of \(2\) and \(3\) modulo \(7\) are \(3\) and \(6\), respectively. Thus no nontrivial integral ideal has norm at most four. Minkowski's theorem gives
\[
h_K=1.
\]

The prime \(43\) splits completely in \(K\). Fix
\[
\mathfrak P=(43,\zeta_7-4).
\]

Indeed, the successive positive powers of \(4\) modulo \(43\), through the seventh, are
\[
4,\ 16,\ 21,\ 41,\ 35,\ 11,\ 1.
\]

Fix an identification of the order-three subgroup of \(\mathbf F_{43}^\times\) with \(\mu_3\subset\mathbf C^\times\).

For an ideal prime to \(\mathfrak P c\mathfrak P\), choose a generator \(\alpha\) and define
\[
\theta((\alpha))
=
\left(
\frac{\alpha}{c\alpha}\bmod\mathfrak P
\right)^{14}.
\tag{14}
\]

This is independent of the choice of generator. For a unit \(u\), the quotient \(u/cu\) is a unit all of whose archimedean conjugates have absolute value one. By Kronecker's theorem it is a root of unity in \(K\), hence belongs to \(\mu_{14}\).

The Chinese remainder theorem permits independent variation of \(\alpha\) modulo \(\mathfrak P\) and \(c\mathfrak P\). Consequently (14) is nontrivial of order three, and its conductor is exactly
\[
\mathfrak P c\mathfrak P.
\]

It defines a finite-order Hecke character of \(K\), also denoted \(\theta\). Its conjugate satisfies
\[
\theta^c=\theta^{-1}.
\]

The orbit of the conductor has three elements, corresponding to the three conjugate pairs of primes over \(43\). Its stabilizer is \(\{1,c\}\). Since \(\theta\neq\theta^{-1}\), the character itself has trivial stabilizer.

The six Galois conjugates of \(\theta\) are therefore distinct.

### 7.2. The induced Artin representation

Use class field theory to regard \(\theta\) as a finite-order Galois character, with compatible coefficient embeddings, and put
\[
R=\operatorname{Ind}_{\Gamma_K}^{\Gamma_{\mathbf Q}}\theta.
\]

The trivial stabilizer of \(\theta\) implies that \(R\) is absolutely irreducible. Its image is finite, so it is geometric, with all Hodge–Tate weights zero.

Let \(t\in\Gamma_{\mathbf Q}\) lift a generator of \(C_6\). Then \(t^3\) acts on \(\theta\) by inversion. Since \(t^6\in\Gamma_K\) commutes with \(t^3\),
\[
\theta(t^6)=\theta(t^6)^{-1}.
\]
Its order divides three, so
\[
\theta(t^6)=1.
\]

Choose an induced basis \(e_0,\ldots,e_5\), indexed cyclically, such that
\[
te_i=e_{i+1}.
\]
The six \(\Gamma_K\)-characters on these basis lines occur in inverse pairs on opposite indices.

Define an alternating form by
\[
B(e_i,e_{i+3})=(-1)^i
\qquad(i\bmod6),
\]
with all other entries zero.

This form is nondegenerate. It is invariant under \(\Gamma_K\), and
\[
B(te_i,te_{i+3})=-B(e_i,e_{i+3}).
\]

Its multiplier is therefore the character of \(C_6\) taking a generator to \(-1\). This is the quadratic character \(\omega\) of the unique quadratic subfield
\[
\mathbf Q(\sqrt{-7})\subset K.
\]

In particular,
\[
\det R=\omega^3=\omega.
\]

### 7.3. Automorphic induction and local comparison

Set
\[
\Pi=\operatorname{AI}_{K/\mathbf Q}(\theta).
\]

Cyclic automorphic induction gives a unitary cuspidal representation of \(\mathrm{GL}_6(\mathbf A_{\mathbf Q})\). Its base change to \(K\) is
\[
\operatorname{BC}_{K/\mathbf Q}(\Pi)
=
\boxplus_{g\in C_6}\theta^g.
\tag{15}
\]

Moreover,
\[
\Pi\otimes\kappa\simeq\Pi
\tag{16}
\]
for a faithful character \(\kappa\) of \(C_6\), viewed as a Hecke character of \(\mathbf Q\).

These facts follow from [Henniart, *Induction automorphe globale pour les corps de nombres*, Theorems 2–3](https://www.numdam.org/article/BSMF_2012__140_1_1_0.pdf#page=6) and the description of the cuspidal support in [§2.6](https://www.numdam.org/article/BSMF_2012__140_1_1_0.pdf#page=12).

We record an all-place verification of the parameter comparison.

For a place \(v\) of \(\mathbf Q\), choose \(w\mid v\) in \(K\), set
\[
d=[K_w:\mathbf Q_v],
\qquad
P_v=\operatorname{rec}_v(\Pi_v).
\]

By local compatibility of cyclic base change, the restriction of \(P_v\) to \(W_{K_w}\) is the direct sum of the six conjugate local characters occurring in (15). At finite places, this also forces the Deligne monodromy operator to vanish.

For the all-place base-change theorem and its local interpretation, see [Henniart, §1.11 and Theorem 4](https://www.numdam.org/article/BSMF_2012__140_1_1_0.pdf#page=7). His Theorem 5 concerning local automorphic induction is stated only for finite places.

The local character \(\kappa_v\) generates the character group of the decomposition subgroup of order \(d\). Inducing the restricted parameter back and using (16) gives
\[
\begin{aligned}
P_v^{\oplus d}
&\simeq
\bigoplus_{i=0}^{d-1}P_v\otimes\kappa_v^i\\
&\simeq
\operatorname{Ind}_{W_{K_w}}^{W_{\mathbf Q_v}}
\operatorname{Res}_{W_{K_w}}P_v\\
&\simeq
\left(
\bigoplus_{w'\mid v}
\operatorname{Ind}_{W_{K_{w'}}}^{W_{\mathbf Q_v}}
\theta_{w'}
\right)^{\oplus d}.
\end{aligned}
\tag{17}
\]

In the last line, each place above \(v\) contributes \(d\) conjugate terms with isomorphic inductions.

Cancellation gives the desired local comparison
\[
P_v\simeq
\bigoplus_{w'\mid v}
\operatorname{Ind}_{W_{K_{w'}}}^{W_{\mathbf Q_v}}
\theta_{w'}.
\tag{18}
\]

At finite places this is the Frobenius-semisimple Weil–Deligne parameter of \(R\), with zero monodromy. At infinity it is the corresponding real Weil parameter
\[
P_\infty\simeq
3(\mathbf1\oplus\mathrm{sgn}).
\tag{19}
\]

### 7.4. The exterior-square pole

The fifteen basis wedges \(e_i\wedge e_j\) break into three cyclic orbits, of lengths
\[
6,\quad6,\quad3.
\]

The first two orbits consist of pairs at cyclic distance one and two. Their representations, after twisting by \(\omega^{-1}\), are
\[
\operatorname{Ind}_{\Gamma_K}^{\Gamma_{\mathbf Q}}
(\theta\theta^t),
\qquad
\operatorname{Ind}_{\Gamma_K}^{\Gamma_{\mathbf Q}}
(\theta\theta^{t^2}),
\]
up to the choice of orientation for the generator.

Both inducing characters are nontrivial. Indeed, the only conjugate of \(\theta\) equal to \(\theta^{-1}\) is \(\theta^{t^3}\).

For the orbit of opposite pairs, \(\Gamma_K\) acts trivially and \(t^3\) reverses wedge orientation. The factor
\[
\omega^{-1}(t^3)=-1
\]
cancels this sign. The twisted action on the three-dimensional orbit is therefore the regular representation of \(C_3\), inflated from the quotient corresponding to \(K^+/\mathbf Q\).

Consequently,
\[
\begin{aligned}
\wedge^2R\otimes\omega^{-1}
\simeq{}&
\operatorname{Ind}_{\Gamma_K}^{\Gamma_{\mathbf Q}}
(\theta\theta^t)\\
&\oplus
\operatorname{Ind}_{\Gamma_K}^{\Gamma_{\mathbf Q}}
(\theta\theta^{t^2})\\
&\oplus
\operatorname{Ind}_{\Gamma_{K^+}}^{\Gamma_{\mathbf Q}}\mathbf1.
\end{aligned}
\tag{20}
\]

For a sufficiently large finite set \(S\), equality of unramified Euler factors gives
\[
L^S(s,\Pi,\wedge^2\otimes\omega^{-1})
=
\zeta_{K^+}^{S}(s)
L_K^{S}(s,\theta\theta^t)
L_K^{S}(s,\theta\theta^{t^2}),
\tag{21}
\]
where the superscripts on the right denote removal of the places above \(S\).

The two nontrivial finite-order Hecke \(L\)-functions are finite and nonzero at \(s=1\). The Dedekind zeta factor has a simple pole there.

Thus the left-hand side has a simple pole at \(1\).

Hundley–Sayag descent now gives a globally generic cuspidal representation \(\pi\) of split \(\mathrm{GSpin}_7(\mathbf A_{\mathbf Q})\) with central character \(\omega\) and weak defining transfer \(\Pi\).

### 7.5. The nonsquare places and the support test

The quadratic character of discriminant \(-7\) has
\[
\omega_\infty=\mathrm{sgn},
\qquad
\omega_7(-1)=-1.
\]

At every other finite place it is unramified and hence trivial on \(-1\).

It follows from (12), and from the real character group at infinity, that the multiplier has no local square root at precisely \(7\) and \(\infty\).

At \(7\), the field \(K\) is totally ramified of degree six, with uniformizer \(1-\zeta_7\). The character \(\theta\) is unramified there, and
\[
\frac{1-\zeta_7}{1-\zeta_7^{-1}}=-\zeta_7.
\]

The right-hand side is a fourteenth root of unity. Formula (14) shows that \(\theta\) is trivial on the uniformizer and therefore trivial on \(K_w^\times\).

Equation (18) identifies \(P_7\) with the regular representation of \(C_6\). If \(\xi\) is a generator of its character group, then
\[
P_7\simeq\bigoplus_{j=0}^5\xi^j,
\qquad
\omega_7=\xi^3.
\]

The involution \(\rho\mapsto\rho^\ast\) acts on the exponents by
\[
j\longmapsto3-j\pmod6.
\]
Its three pairs are
\[
\{0,3\},\qquad
\{1,2\},\qquad
\{4,5\}.
\]

There are no fixed points. Hence
\[
D_7=\varnothing,
\qquad
d_7=0.
\]

For example, an inducing torus datum is
\[
(\omega_7;1,\xi,\xi^4).
\]

At \(43\), the extension \(K/\mathbf Q\) splits completely, so (18) is a direct sum of six unitary characters.

At every other finite place the Artin representation is unramified, hence its semisimple Weil parameter is a sum of unramified unitary characters.

Thus all finite general linear supports consist of unitary characters. In particular, Lemma 3 gives \(d_v=0\) at every finite place, since a nonempty residual support would contain an even-degree supercuspidal constituent of degree at least two.

Condition (2) holds. Theorem 1 gives uniqueness of \(\pi\).

### 7.6. Intrinsic local parameters in the example

We can identify the actual local GSpin representations in this example.

At every finite place, Lemma 3 gives a toral inducing datum
\[
(\omega_v;\chi_1,\chi_2,\chi_3).
\]
All the \(\chi_i\) are unitary because the support calculation retained the exact exponents.

The parameter \(\phi_v\) of this torus character has defining weights
\[
\chi_1,\ \chi_2,\ \chi_3,\
\omega_v\chi_3^{-1},\
\omega_v\chi_2^{-1},\
\omega_v\chi_1^{-1}
\tag{22}
\]
and trivial Deligne factor. These weights follow from the root coordinates of [Asgari–Shahidi, equations (60)–(64)](https://arxiv.org/pdf/math/0411035#page=37).

We verify that its normalized principal series is irreducible.

Decompose the defining parameter space into character eigenspaces \(V_\chi\). The alternating form pairs \(V_\chi\) perfectly with \(V_{\omega_v\chi^{-1}}\).

A two-element orbit contributes a general linear factor to the centralizer in \(\mathrm{Sp}_6(\mathbf C)\). A self-paired character contributes a symplectic factor on its eigenspace. These groups are connected, including when characters repeat.

Thus
\[
Z_{\mathrm{Sp}_6(\mathbf C)}(\phi_v)
\]
is connected.

Every complex similitude has a square root. Consequently,
\[
Z_{\mathrm{GSp}_6(\mathbf C)}(\phi_v)
=
\mathbf C^\times
Z_{\mathrm{Sp}_6(\mathbf C)}(\phi_v),
\]
with intersection \(\{\pm I\}\). This centralizer is also connected.

The component group for the principal-series correspondence is therefore trivial, as is the component group on the inducing torus.

The parameter is bounded. Apply [Solleveld, *On Principal Series Representations of Quasi-Split Reductive \(p\)-adic Groups*, Lemma 7.10, pp. 44–45](https://www.math.ru.nl/~solleveld/PrincipalSeriesQS.pdf#page=44), with \(M=T\).

The decomposition of normalized induction has only one possible enhancement. Its multiplicity is
\[
\dim\operatorname{Hom}_{1}(\mathbf1,\mathbf1)=1.
\]

The induction is nonzero, so that single constituent occurs. Hence the entire normalized principal series is irreducible.

It follows that \(\pi_v\) itself is the principal-series representation with parameter \(\phi_v\), and
\[
\iota_3\circ\phi_v
\simeq
\operatorname{rec}_v(\Pi_v)
\simeq
\mathrm{WD}_v(R),
\qquad
\operatorname{sim}\circ\phi_v=\omega_v.
\tag{23}
\]

The boundedness and irreducibility argument are essential here. Toral supercuspidal support alone would allow other phenomena, including Steinberg-type monodromy.

At infinity, (19) and the multiplier \(\mathrm{sgn}\) give two three-dimensional Lagrangian eigenspaces, paired perfectly by the alternating form. In a compatible basis the parameter has defining action
\[
z\longmapsto I_6
\quad(z\in\mathbf C^\times),
\qquad
j\longmapsto
\begin{pmatrix}
I_3&0\\
0&-I_3
\end{pmatrix}.
\]

Its centralizer in \(\mathrm{GSp}_6(\mathbf C)\) consists of matrices
\[
\begin{pmatrix}
A&0\\
0&\lambda\,{}^tA^{-1}
\end{pmatrix},
\qquad
A\in\mathrm{GL}_3(\mathbf C),\quad
\lambda\in\mathbf C^\times,
\]
and is connected.

The real generic representation is uniquely determined by §5.

This completes the proof of Proposition 7. \(\square\)

### 7.7. A quadratic self-twist

The character \(\omega\) is trivial on \(\Gamma_K\). Therefore
\[
R\otimes\omega\simeq R,
\qquad
\Pi\otimes\omega\simeq\Pi.
\]

By (3), the twist
\[
\pi\otimes(\omega\circ N_3)
\]
has the same central character, since \(\omega^2=1\), and the same defining transfer.

The uniqueness theorem consequently gives
\[
\pi\otimes(\omega\circ N_3)\simeq\pi.
\]

Thus this genuine nonsquare example also exhibits a nontrivial quadratic self-twist. The self-twist stabilizes the representation class and creates no second generic descent.

## 8. The remaining higher-rank question

The support calculation gives an exact description of the step still needed to remove condition (2) by this method.

Let \(k\) be a nonarchimedean local field of characteristic zero, \(m\geq3\), and let \(\omega_k\) be a unitary character with
\[
\omega_k(-1)=-1.
\]

Consider generic supercuspidal representations \(\sigma_1,\sigma_2\) of split \(\mathrm{GSpin}_{2m+1}(k)\) satisfying
\[
\omega_{\sigma_1}=\omega_{\sigma_2}=\omega_k,
\qquad
T_m(\sigma_1)\simeq T_m(\sigma_2).
\tag{24}
\]

The required additional assertion is
\[
\sigma_1\simeq\sigma_2.
\tag{25}
\]

A local converse theorem giving (25), or a sufficiently compatible local Langlands correspondence with uniqueness of the fixed-Whittaker generic member, would remove the remaining restriction.

There are three distinct issues.

First, the defining parameter and similitude determine the full similitude parameter up to conjugacy by Lemma 5. There is no additional ambiguity from the choice of a symplectic form on the defining representation.

Second, equality of parameters still requires a theorem identifying the generic representation within the packet. The construction of generic parameters through Langlands–Shahidi factors does not by itself supply this injectivity. For example, [Kim, Theorem 5.6 and Definition 5.7](https://arxiv.org/pdf/1507.07156#page=15) describe the relation between parameters and local factors and introduce a corresponding generic packet formulation. The equality of local factors is precisely the datum whose injectivity must be established here.

Third, the scope of published or announced transfer and packet results must be checked at the supercuspidal level. [Girsch–Kurinczuk, Lemma 6.4](https://arxiv.org/pdf/2610.31615#page=34) states generic transfer injectivity for odd special orthogonal, symplectic and unitary groups. Its list does not include general spin groups.

The treatment of general spin groups in [Helm–Solleveld–Xu, Appendix A.4](https://arxiv.org/pdf/2606.10149#page=43) invokes a local correspondence attributed to Mœglin and the results of Aubert–Moussaoui–Solleveld. The latter discuss incomplete supercuspidal proof dependencies explicitly [following their Theorem 2.1, pp. 19–20](https://arxiv.org/pdf/2211.08196#page=19). An application to (24) would additionally require compatibility of the relevant parameter assignment with the defining Asgari–Shahidi transfer.

The proof here does not invoke those unresolved comparisons.

Accordingly, the conclusion established in this manuscript is the finite-place criterion (2), with unrestricted archimedean parameters, together with its conditional arithmetic interpretation and the explicit nonsquare Artin example.

The outstanding case is generic supercuspidal injectivity in residual rank at least three at a finite place with nonsquare central character. No counterexample to that injectivity is asserted.

This is a paper proof, not an end-to-end Lean formalization.
