# Cyclic potential liftability for split \(\mathrm{SL}_n\)

## Abstract

Assuming classical reciprocity for general linear groups in ranks \(n\) and one, we obtain a correspondence between absolutely projectively irreducible geometric Galois parameters admitting a geometric linear lift over some cyclic extension and certain embedded cuspidal restriction spaces for split \(\mathrm{SL}_n\).

The construction allows arbitrary Hecke characters in the auxiliary descent. An infinity-type calculation transports the lifting problem to auxiliary quadratic extensions over arbitrary number fields. Comparison over composita makes the resulting global automorphic twist class independent of the auxiliary extension.

Weak GL reciprocity gives matching of semisimple projective Frobenius classes on a density-one set of places. Full finite-place GL compatibility gives the projective Weil–Deligne comparison at every finite place, retaining monodromy. A mixed-parity dihedral example shows that the correspondence strictly enlarges the geometric-linear-lift locus.

## 1. Statement and conventions

Let \(F\) be a number field, \(n\geq2\), and fix an isomorphism
\[
\iota:\overline{\mathbf Q}_\ell\xrightarrow{\sim}\mathbf C.
\]
For a number field \(D\), write
\[
\Gamma_D=\operatorname{Gal}(\overline F/D),
\qquad
C_D=\mathbf A_D^\times/D^\times.
\]
Write \(q:\mathrm{GL}_n\to\mathrm{PGL}_n\) for the central quotient. The dual group of split \(\mathrm{SL}_n\) is \(\mathrm{PGL}_n\).

A geometric linear representation is continuous, finitely ramified and de Rham at every place above \(\ell\). For projective representations we use the corresponding definition through a faithful algebraic representation of \(\mathrm{PGL}_n\), such as its adjoint representation. Absolute projective irreducibility means that the image preserves no proper nonempty projective linear subspace over \(\overline{\mathbf Q}_\ell\).

Hecke characters may be nonunitary. A twist of a GL representation by a Hecke character is taken through the determinant. Norm pullback of a character \(\lambda\) from \(D\) to \(D'\) is denoted by \(\lambda_{D'}=\lambda\circ N_{D'/D}\) when the ground field is clear.

We normalize Galois conjugation by
\[
r^s(g)=r(sgs^{-1}),\qquad
\mu^\sigma(x)=\mu(\sigma x),\qquad
\Pi^\sigma(g)=\Pi(\sigma g),
\]
where \(s\) induces the field automorphism \(\sigma\). This is the convention for automorphic representations used in [Badulescu–Henniart, §4](https://arxiv.org/pdf/1605.06948#page=17).

### Arithmetic input

Assume the following classical GL reciprocity statements over number fields.

1. Absolutely irreducible geometric \(n\)-dimensional representations correspond bijectively to \(L\)-algebraic cuspidal automorphic representations of \(\mathrm{GL}_n\).
2. The correspondence matches geometric Frobenius eigenvalues with normalized Satake parameters outside a finite set, with uniqueness in both directions.
3. Rank-one reciprocity identifies geometric characters with algebraic Hecke characters, compatibly with class field theory.

These are the arithmetic inputs modeled by the [pinned GL statement, lines 13–52](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/AllWeights/GaloisRepresentations/AutomorphicToGalois/Statement.lean#L13-L52).

Compatibility with algebraic character twists and field automorphisms follows from the almost-everywhere comparison and uniqueness. We state the stronger finite-place hypothesis separately in §5.

### The two sets

Let \(\mathscr P_{\mathrm{cyc}}(F)\) be the set of \(\mathrm{PGL}_n(\overline{\mathbf Q}_\ell)\)-conjugacy classes of absolutely projectively irreducible geometric representations
\[
\bar r:\Gamma_F\longrightarrow
\mathrm{PGL}_n(\overline{\mathbf Q}_\ell)
\]
such that, for some finite cyclic extension \(E/F\), the restriction \(\bar r|_{\Gamma_E}\) admits a geometric linear lift. This initial lift may be reducible.

Let \(\mathscr A_{\mathrm{cyc}}(F)\) be the set of cuspidal automorphic representations \(\pi\) of \(\mathrm{GL}_n(\mathbf A_F)\), allowing essentially unitary normalization and taken modulo arbitrary Hecke character twists, with the following property. There are a finite cyclic extension \(E/F\) and a Hecke character \(\mu\) of \(E\) such that
\[
\mathrm{BC}_{E/F}(\pi)\otimes\mu
\]
is cuspidal and \(L\)-algebraic.

The trivial extension is permitted in both definitions.

### Theorem

Under the arithmetic input above, there is a natural bijection
\[
\boxed{
\mathscr P_{\mathrm{cyc}}(F)
\ \longleftrightarrow\
\mathscr A_{\mathrm{cyc}}(F).
}
\]

Equivalently, the automorphic objects are the embedded restriction spaces
\[
\mathcal R(\pi)
=
\{f|_{\mathrm{SL}_n(\mathbf A_F)}:f\in\pi^\infty\}
\subset
\mathcal A^\infty_{\mathrm{cusp}}
\bigl(\mathrm{SL}_n(F)\backslash\mathrm{SL}_n(\mathbf A_F)\bigr)
\]
arising from the indicated twist classes.

The correspondence has the following compatibility properties.

- Under weak GL matching, the semisimple projective Frobenius classes agree on a set of finite places of natural and Dirichlet density one.
- Under full finite-place GL compatibility, the projective Weil–Deligne parameters agree after Frobenius semisimplification at every finite place, including their monodromy operators.

The theorem extends the [geometric-linear-lift correspondence](https://github.com/jawest/langlands-atg/blob/fb228e0d2bf55597280ee511108cf9b7291f8a57/research/reductive-reciprocity/split-sl.md). The enlargement is strict already in rank two.

### Relation to earlier work

Patrikis develops the relevant lifting and descent methods in [*Variations on a theorem of Tate*, §3.3](https://arxiv.org/pdf/1207.6724#page=79). His Lemmas 3.3.3–3.3.5 analyze the cyclic character obstruction. The proof of [Corollary 3.3.6](https://arxiv.org/pdf/1207.6724#page=81) compares auxiliary quadratic CM extensions and varies split places to establish conditional weak projective automorphy over totally real fields. [Proposition 3.3.7](https://arxiv.org/pdf/1207.6724#page=84) treats a converse for \(L\)-algebraic cuspidal \(\mathrm{SL}_n\) representations over totally real fields under an archimedean temperedness assumption.

The argument here starts with cyclic potential liftability, retains the exact projective extension data, and compares embedded automorphic restriction spaces. The character transport in §3 applies over arbitrary number fields.

## 2. Exact descent over a fixed cyclic extension

Fix a cyclic extension \(E/F\) of degree \(d\). In this section suppose that the chosen geometric lift over \(E\) is absolutely irreducible.

### 2.1. The scalar conjugation character

Choose \(s\in\Gamma_F\) above a generator \(\sigma\) of \(\operatorname{Gal}(E/F)\), and put \(h=s^d\in\Gamma_E\).

Let
\[
r:\Gamma_E\longrightarrow\mathrm{GL}_n(\overline{\mathbf Q}_\ell)
\]
be a geometric lift of \(\bar r|_{\Gamma_E}\). After aligning the projectivizations, choose a matrix \(T\) lifting \(\bar r(s)\).

There is a unique character \(\delta\) satisfying
\[
r^s(g)=\delta(g)\,T r(g)T^{-1}.
\tag{1}
\]
Indeed, the two sides without the scalar have identical projectivizations, and multiplicativity forces the ratio to be a character.

Continuity and finite ramification follow from those of the two linear representations. The line spanned by \(T\) in \(\operatorname{Hom}(r,r^s)\) realizes \(\delta\). Stability of de Rham representations under duals, tensor products and subrepresentations proves that \(\delta\) is geometric.

The specified projective extension gives
\[
T^d\sim r(h),
\]
where \(\sim\) denotes proportionality by a scalar. Iteration of (1) and evaluation at \(h\) therefore give
\[
\prod_{i=0}^{d-1}\delta^{s^i}=1,
\qquad
\delta(h)=1.
\tag{2}
\]

These two identities imply that \(\delta\) kills the transfer
\[
\operatorname{Ver}:\Gamma_F^{\mathrm{ab}}
\longrightarrow\Gamma_E^{\mathrm{ab}}.
\]
On \(\Gamma_E\) this follows from the product identity, and on \(s\) it follows from \(\operatorname{Ver}(s)=h\) in the abelianization.

Let \(\delta_{\mathbf C}\) be the algebraic Hecke character corresponding to \(\delta\). Compatibility of rank-one reciprocity with transfer and the diagonal inclusion of idèle classes gives
\[
\delta_{\mathbf C}|_{C_F}=1.
\tag{3}
\]
Equivalently, this follows by computing the character on unramified uniformizers outside a finite set and applying rank-one uniqueness.

The derivation of (1)–(3) uses the given projective extension and remains valid for a reducible linear lift. We will use this observation in §3.

### 2.2. Character correction

For cyclic \(E/F\), condition (3) is equivalent to the existence of a Hecke character \(\mu\) of \(E\) satisfying
\[
\frac{\mu^\sigma}{\mu}=\delta_{\mathbf C}.
\tag{4}
\]

Here is a direct argument. Hilbert 90 applied to the idèle class sequence gives \(C_E^\sigma=C_F\). The formula
\[
\frac{\sigma(x)}{x}\longmapsto\delta_{\mathbf C}(x)
\]
therefore defines a character of \((\sigma-1)C_E\).

The character \(\delta_{\mathbf C}\) is unitary, since it is trivial on \(C_F\) and the norm-one idèle class group is compact. The modulus quotient of \(C_E\) admits a \(\sigma\)-invariant splitting through \(C_F\). Consequently \((\sigma-1)C_E\) is the image of the compact norm-one subgroup. The displayed character is continuous by the compact quotient property. Pontryagin duality extends it to a unitary character \(\mu\) of \(C_E\).

Two solutions of (4) differ by an invariant character. Cyclic idèle-class Hilbert 90 identifies the kernel of \(N_{E/F}\) with \((\sigma-1)C_E\). Thus an invariant character factors through the norm image and extends to a character of \(C_F\).

This is the character exact sequence used in [Patrikis, Lemma 3.3.3](https://arxiv.org/pdf/1207.6724#page=79). The distinction between the norm identity alone and the additional transfer condition is important here.

### 2.3. Automorphic descent

Let \(\Pi(r)\) be the cuspidal GL partner of \(r\). By compatibility with conjugation and algebraic twists,
\[
\Pi(r)^\sigma\simeq\Pi(r)\otimes\delta_{\mathbf C}.
\]
Equation (4) makes
\[
B=\Pi(r)\otimes\mu^{-1}
\]
invariant under \(\operatorname{Gal}(E/F)\).

Cyclic base change and descent supply a cuspidal automorphic representation \(\pi\) over \(F\) satisfying
\[
\mathrm{BC}_{E/F}(\pi)\simeq B.
\tag{5}
\]
All possible descents differ by characters of \(\operatorname{Gal}(E/F)\). We use [Badulescu–Henniart, Theorem E](https://arxiv.org/pdf/1605.06948#page=20) and [Clozel–Rajan, Theorem 3 and its following remark](https://arxiv.org/pdf/1806.02513#page=3). Statements in the unitary normalization apply after removing a real norm power, which can subsequently be restored.

Changing a solution \(\mu\) of (4) by a norm pullback changes \(\pi\) by an \(F\)-Hecke twist.

If \(r\) is replaced by \(r\otimes\xi\), where \(\xi\) is geometric, then \(\delta\) is replaced by \(\delta\,\xi^s/\xi\). One may correspondingly replace \(\mu\) by \(\mu\xi_{\mathbf C}\), leaving \(B\) unchanged. Every other geometric lift of the same projective parameter arises in this way after conjugation, by the scalar-ratio argument.

The construction thus defines a global GL twist class.

### 2.4. The inverse construction

Conversely, let \(\pi\) be cuspidal with
\[
B=\mathrm{BC}_{E/F}(\pi)
\]
cuspidal, and suppose \(B\otimes\mu\) is \(L\)-algebraic. Attach its absolutely irreducible geometric representation \(r\).

The Hecke character \(\mu^\sigma/\mu\) is algebraic. Indeed, the \(L\)-algebraic cusps \(B\otimes\mu\) and \((B\otimes\mu)^\sigma\) differ by this character. At every embedding their integral multisets of infinitesimal exponents differ by translation by the corresponding exponent of the character. The translation is integral.

Let \(\delta\) be the associated geometric character. GL uniqueness yields an intertwiner \(T\) satisfying (1), unique up to scalar.

The telescoping identity for \(\mu^\sigma/\mu\) implies the first equation of (2). Iterating (1) now shows that \(r(h)^{-1}T^d\) commutes with \(r(\Gamma_E)\). Schur's lemma gives \(T^d\sim r(h)\). Hence the assignments
\[
\bar r|_{\Gamma_E}=qr,\qquad
\bar r(s)=qT
\]
satisfy the defining relations for the extension and determine a continuous projective representation of \(\Gamma_F\).

The representation is absolutely projectively irreducible because this holds on \(\Gamma_E\). It is geometric by finite descent of de Rhamness applied to its adjoint representation and by finite ramification.

If \(\mu\) is replaced by \(\mu\eta\) with \(B\otimes\mu\eta\) also \(L\)-algebraic, then \(\eta\) is algebraic. The new Galois representation is \(r\otimes\eta_\ell\), and the same \(T\) satisfies the changed conjugation equation. Thus \(qT\) is unchanged. Replacing \(\pi\) by \(\pi\otimes\lambda\) can be absorbed by changing \(\mu\) by \(\lambda_E^{-1}\).

These constructions are inverse. In particular, starting from \(\bar r\), the original \(T\) satisfies the recovered equation, whose intertwiner is unique up to scalar. Starting from \(\pi\), equation (5) recovers its twist class.

This proves the fixed-extension assertion on the locus of irreducible upstairs lifts.

### 2.5. Self-twists

The exact character in (1) retains information that the upstairs projective isomorphism class can lose.

For irreducible \(r\), put
\[
X(r)=\{\xi:r\otimes\xi\simeq r\}.
\]
Schur's lemma identifies this group with the projective centralizer of \(qr(\Gamma_E)\). Given one projective extension, conjugation by its value at \(s\) defines the cyclic action on the centralizer. The set of extensions up to conjugacy is then a torsor under
\[
H^1(C_d,X(r))
=
\frac{\ker N_\sigma}{(\sigma-1)X(r)}.
\]

Indeed, changing an extension amounts to multiplying its generator by a centralizer element satisfying the cocycle condition. Conjugation by a centralizer element changes that cocycle by a coboundary.

The construction above keeps the specified value of the projective generator through the exact scalar conjugation identity. No triviality assumption on \(X(r)\) is required.

## 3. Transport to auxiliary quadratic fields

We now allow the original cyclic lifting field \(E/F\) to have a reducible geometric lift. The first task is to move the scalar correction to an auxiliary field.

### 3.1. Character transport lemma

**Lemma.** Let \(E/F\) be cyclic of degree \(d\), and let \(\mu\) be a unitary Hecke character of \(E\) such that \(\mu^\sigma/\mu\) is algebraic. Let \(K/\mathbf Q\) be an imaginary quadratic field linearly disjoint from \(E\), and put
\[
E'=FK,\qquad L=EK.
\]
There is a unitary Hecke character \(\mu'\) of \(E'\) such that
\[
\nu=
\frac{\mu'\circ N_{L/E'}}{\mu\circ N_{L/E}}
\tag{6}
\]
is algebraic.

**Proof.** Let \(\alpha=\mu|_{C_F}\), and define
\[
\beta=
\frac{\mu^d}{\alpha\circ N_{E/F}}
=
\prod_{\gamma\in\operatorname{Gal}(E/F)}
\frac{\mu}{\mu^\gamma}.
\]
This is a unitary algebraic character, since every conjugation quotient in the product is algebraic.

We specify the archimedean conventions. At a real embedding \(b\), write a local character as
\[
\operatorname{sgn}(x)^\epsilon |x|^{a_b}.
\]
At a pair of complex embeddings \(b,\bar b\), write it as
\[
(z/|z|)^{a_b-a_{\bar b}}|z|^{a_b+a_{\bar b}}.
\]
In particular the difference \(a_b-a_{\bar b}\) is integral. We use ordinary complex absolute value in this expression.

Let \(a_b\) be the labeled exponents of \(\mu\), and \(A_a\) those of \(\alpha\). Then
\[
A_a=\sum_{b\mid a}a_b,
\]
counting both complex embeddings above each real embedding. Pullback through the complex-to-real norm copies a real exponent to both complex labels and kills the sign.

Put
\[
x_b=a_b-A_{b|F}/d.
\]
The numbers \(dx_b\) are precisely the labeled exponents of \(\beta\). Therefore
\[
dx_b\in\mathbf Z,\qquad x_{\bar b}=-x_b.
\]

By the Weil–Artin infinity-type theorem, in the form of [Patrikis, Lemma 2.3.4 and Remark 2.3.5](https://arxiv.org/pdf/1207.6724#page=30), the exponents of \(\beta\) factor through the maximal CM subfield \(D\) of \(E\). If there is no CM subfield, the unitary algebraic character has zero infinity exponents. In that case take \(D_0=\mathbf Q\) and all the residual exponents below to be zero.

Otherwise \(D\) is stable under \(\operatorname{Gal}(E/F)\). The image \(H\) of this group in \(\operatorname{Aut}(D)\) has fixed field
\[
D_0=D\cap F.
\]
Hence \(D/D_0\) is Galois with group \(H\). For every \(\gamma\in\operatorname{Gal}(E/F)\) one has
\[
x_{b\gamma}-x_b=a_{b\gamma}-a_b\in\mathbf Z.
\]
Since \(H\) acts transitively on the extensions of any fixed embedding of \(D_0\), the residue of \(x_b\) modulo \(\mathbf Z\) depends only on \(b|_{D_0}\). This argument applies without a normality hypothesis on \(D/\mathbf Q\).

The CM involution commutes with \(H\), so \(D_0\) is either totally real or CM. Consequently
\[
J=D_0K
\]
is CM and is contained in \(E'\).

For each embedding \(j:J\hookrightarrow\mathbf C\), choose a lift \(x'_j\) of the residue indexed by \(j|_{D_0}\) such that
\[
x'_{\bar j}=-x'_j,\qquad dx'_j\in\mathbf Z.
\]
These choices can be made independently on conjugate pairs. In particular the residue \(1/2\) at a real embedding of \(D_0\) allows opposite representatives \(1/2,-1/2\) on \(J\).

Prescribe the infinity exponents on \(E'\) by
\[
a'_{b'}=A_{b'|F}/d+x'_{b'|J}.
\]
For every embedding \(\tau:L\hookrightarrow\mathbf C\),
\[
a'_{\tau|E'}-a_{\tau|E}\in\mathbf Z.
\]
The differences at conjugate embeddings are opposite. It follows that the new exponents have integral angular differences and purely imaginary radial sums. They define a legitimate unitary infinity character of \(E'\).

Its \(d\)-th power at infinity is the norm pullback of the infinity character of \(\alpha\), multiplied by the pullback of the integral antisymmetric CM type \((dx'_j)_j\) on \(J\). The latter has finite image on units, since \(u/\bar u\) is a root of unity for every CM unit \(u\). Taking norms of units from \(E'\) to \(J\) preserves this property.

Thus the prescribed infinity character itself has finite image on global units. The unit criterion of [Patrikis, Lemma 2.3.1](https://arxiv.org/pdf/1207.6724#page=29) supplies a unitary Hecke character \(\mu'\) with this infinity type. The integral differences on \(L\) prove that (6) is algebraic. \(\square\)

The argument works over arbitrary \(F\). In particular \(E'\) need not itself be a CM field.

For a nonunitary \(\mu\), first remove a real modulus power and then restore the same power on \(E'\). The two modulus powers have identical pullbacks to \(L\).

### 3.2. Transporting the geometric lift

Let \(\bar r\in\mathscr P_{\mathrm{cyc}}(F)\), and choose a geometric lift \(r_E\) over a cyclic extension \(E/F\). Derive (1)–(4) using the specified global projective action, without imposing irreducibility on \(r_E\).

Apply the lemma, and let \(\nu_\ell\) be the geometric character attached to (6). Set
\[
R_L=r_E|_{\Gamma_L}\otimes\nu_\ell.
\]

Choose \(t\in\Gamma_{E'}\) inducing \(\sigma\) on \(E\). Since \(E\) and \(E'\) are linearly disjoint over \(F\), the element \(t\) generates the cyclic quotient \(\operatorname{Gal}(L/E')\).

Let \(T_t\) be a matrix lifting \(\bar r(t)\). Equation (6) gives
\[
\frac{\nu_\ell^t}{\nu_\ell}
=
\delta^{-1}|_{\Gamma_L}.
\]
Consequently
\[
R_L^t=T_t R_L T_t^{-1}.
\]
Projectivity also gives
\[
T_t^d\sim R_L(t^d).
\]
Rescale \(T_t\) by a scalar to obtain equality. The two relations define a continuous linear extension \(R_{E'}\) of \(R_L\) to \(\Gamma_{E'}\), with
\[
qR_{E'}=\bar r|_{\Gamma_{E'}}.
\]

The extension is finitely ramified. At places above \(\ell\), de Rhamness descends through finite local extensions, so \(R_{E'}\) is geometric.

### 3.3. Ensuring irreducibility

Let \(G\) be the Zariski closure of \(\bar r(\Gamma_F)\), and let \(F_0/F\) be the finite extension cut out by its component-group quotient. Choose \(K\) disjoint from \(EF_0\) in addition to the preceding requirements.

The finite-index subgroup \(\bar r(\Gamma_{E'})\) has Zariski closure containing \(G^\circ\). Since \(E'\cap F_0=F\), it meets every component of \(G\). Its Zariski closure is therefore \(G\).

Absolute projective irreducibility over \(F\) now implies absolute irreducibility of \(R_{E'}\).

There are infinitely many suitable \(K\). Moreover, for any finite set \(S\) of rational primes one may require all primes of \(S\) to split in \(K\). For example, take \(K=\mathbf Q(\sqrt{-p})\) with a sufficiently large prime
\[
p\equiv-1\pmod{8\prod_{r\in S,\ r\text{ odd}}r}.
\]
Dirichlet's theorem supplies infinitely many such primes, and one can exclude the finitely many unwanted quadratic subfields.

We have proved that every member of \(\mathscr P_{\mathrm{cyc}}(F)\) admits an absolutely irreducible geometric lift over infinitely many quadratic extensions \(FK/F\), with prescribed splitting at any finite set of places.

## 4. Independence of the auxiliary field

We compare a cyclic lifting field \(E/F\) with an auxiliary quadratic lifting field \(E'=FK\). Suppose both have absolutely irreducible geometric lifts \(r_1,r_2\), respectively. Write \(E_1=E\), \(E_2=E'\), and \(L=EE'\).

### 4.1. Cuspidality over the compositum

Choose \(K\) so that \(r_1|_{\Gamma_L}\) remains absolutely irreducible. Only finitely many additional quadratic fields need to be excluded. Indeed, reducibility upon restriction to an index-two subgroup forces the corresponding quadratic self-twist of \(r_1\). There are only finitely many self-twists, since the distinct character subrepresentations in \(\operatorname{End}(r_1)\) are linearly independent.

Equivalently, one may impose disjointness from the component field of the Zariski closure of \(r_1(\Gamma_E)\).

After aligning the projectivizations, write
\[
r_2|_{\Gamma_L}=r_1|_{\Gamma_L}\otimes\xi.
\]
The scalar-ratio argument makes \(\xi\) geometric. Both linear restrictions are absolutely irreducible.

We claim that
\[
\mathrm{BC}_{L/E_i}\Pi(r_i)
\]
is cuspidal for \(i=1,2\).

If one of these cyclic base changes were noncuspidal, the cuspidality criterion of [Badulescu–Henniart, Theorem E(a)](https://arxiv.org/pdf/1605.06948#page=20) would give a nontrivial self-twist of \(\Pi(r_i)\) through \(\operatorname{Gal}(L/E_i)\). Rank-one compatibility and GL uniqueness would give the corresponding self-twist of \(r_i\).

An intertwiner for that self-twist commutes with \(r_i(\Gamma_L)\), because the character is trivial on \(\Gamma_L\). Schur's lemma forces the intertwiner to be scalar, which forces the character to be trivial. This contradiction proves the claim.

The unramified Frobenius power rule and GL uniqueness now identify these base changes with the GL partners of the restricted Galois representations. We also use the isobaric strong multiplicity-one theorem of [Jacquet–Shalika II, Theorem (4.4)](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=34) to identify iterated base changes through different cyclic towers. Their Satake multisets agree outside a finite set because residue degrees multiply.

### 4.2. The comparison character

For \(i=1,2\), let \(\mu_i\) be the actual correcting character for the cyclic extension \(E_i/F\) and its specified projective action. Let \(\pi_i\) be a descent satisfying
\[
\Pi(r_i)\simeq
\mathrm{BC}_{E_i/F}(\pi_i)\otimes\mu_i.
\]
Write \(\mu_{i,L}=\mu_i\circ N_{L/E_i}\).

The comparison of the restricted lifts gives
\[
\mathrm{BC}_{L/F}(\pi_2)
\simeq
\mathrm{BC}_{L/F}(\pi_1)\otimes\eta,
\qquad
\eta=\xi_{\mathbf C}
       \frac{\mu_{1,L}}{\mu_{2,L}}.
\tag{7}
\]

Both base changes are cuspidal by §4.1.

We next prove that \(\eta\) is invariant under \(\operatorname{Gal}(L/F)\). This assertion concerns the actual character, so an isomorphism between two twisted cuspidal representations would by itself be insufficient.

For any \(\gamma\in\Gamma_F\), choose the same matrix lifting \(\bar r(\gamma)\) in both computations. Equation (1), iterated over the relevant cyclic quotients, identifies the conjugation character of \(r_i|_{\Gamma_L}\) with the Galois counterpart of
\[
\frac{\mu_{i,L}^\gamma}{\mu_{i,L}}.
\]
Indeed this holds for a generator by construction, holds trivially for elements of \(\Gamma_{E_i}\), and extends by composition.

Substitution of \(r_2|_{\Gamma_L}=r_1|_{\Gamma_L}\otimes\xi\) gives
\[
\frac{\xi_{\mathbf C}^\gamma}{\xi_{\mathbf C}}
=
\frac{\mu_{2,L}^\gamma/\mu_{2,L}}
     {\mu_{1,L}^\gamma/\mu_{1,L}}.
\]
The expression for \(\eta\) in (7) is therefore invariant.

### 4.3. Descent of the comparison character

The extension \(L/F\) is solvable. The character \(\eta\) is invariant, and both cuspidal representations in (7) belong to the image of base change from \(F\).

The hypotheses of [Clozel–Rajan, Lemma 2](https://arxiv.org/pdf/1806.02513#page=8) are now satisfied. It follows that
\[
\eta=\lambda\circ N_{L/F}
\]
for an \(F\)-Hecke character \(\lambda\).

Apply [Clozel–Rajan, Theorem 3(2)](https://arxiv.org/pdf/1806.02513#page=3) to the common cuspidal base change of \(\pi_2\) and \(\pi_1\otimes\lambda\). These representations differ by a character of \(\operatorname{Gal}(L/F)\). If necessary, remove real modulus powers before applying the unitary statements and restore them afterwards.

This proves equality of the global Hecke twist classes of \(\pi_1\) and \(\pi_2\).

For clarity, the character-descent step can also be checked directly in this compositum. Descend \(\eta\) through the quadratic extension \(L/E\) to a character \(\theta\) of \(E\). The cyclic fibre theorem permits adjustment by a character of \(\operatorname{Gal}(L/E)\) so that
\[
\mathrm{BC}_{E/F}(\pi_2)
\simeq
\mathrm{BC}_{E/F}(\pi_1)\otimes\theta .
\]
For \(\sigma\in\operatorname{Gal}(E/F)\), the quotient \(\theta^\sigma/\theta\) is a self-twist of the first base change and has trivial pullback to \(L\). Top cuspidality forces this self-twist to be trivial. Consequently \(\theta\) is invariant and descends through cyclic \(E/F\).

This explains why the cuspidal-image hypothesis suffices even though \(L/F\) can be noncyclic.

### 4.4. Completion of the global bijection

Given two cyclic lifting fields with irreducible geometric lifts, choose one auxiliary quadratic field satisfying the disjointness conditions for both. The preceding comparison proves that both descents determine the same global twist class.

If the initial geometric lift is reducible, §3 supplies an auxiliary field with an irreducible lift. Any two such choices give the same answer by comparison with a further common auxiliary field.

Conversely, an element of \(\mathscr A_{\mathrm{cyc}}(F)\) has a witnessing cyclic extension with cuspidal \(L\)-algebraic corrected base change. The fixed-extension inverse produces a projective parameter in \(\mathscr P_{\mathrm{cyc}}(F)\), and its forward image is the original twist class.

Finally, if two projective parameters produce the same twist class, choose one auxiliary quadratic field on which both have irreducible geometric lifts. The fixed-extension bijection identifies the two projective parameters over \(F\), including their generator actions.

This proves the asserted global bijection.

### 4.5. Embedded restriction spaces

Realize a cuspidal representation \(\pi\) in the space of smooth cusp forms, after unitarization if necessary. A determinant twist does not change its restriction to \(\mathrm{SL}_n(\mathbf A_F)\). The restriction is nonzero because right translation can move a nonzero value to the identity. Constant-term vanishing is preserved since the corresponding parabolic unipotent radicals agree.

The converse uses the embedded restriction theorem recalled in [Anandavardhanan–Matringe, published §5A, Notation 5.1 and following paragraph](https://msp.org/ant/2023/17-1/ant-v17-n1-p.pdf#page=60), citing Hiraga–Saito, Chapter 4. Two such restriction images are equal precisely when their GL representations differ by an automorphic character twist. Otherwise their images are in direct sum.

Accordingly, the global twist class in the theorem can be replaced by its actual embedded restriction space. Each such space is internally multiplicity-free and contains a unique member for each fixed nondegenerate automorphic Whittaker character, by [Anandavardhanan–Matringe, Corollary 5.5](https://msp.org/ant/2023/17-1/ant-v17-n1-p02-p.pdf#page=18).

Distinct embedded restriction spaces can contain isomorphic abstract representations. The correspondence retains the embedding, or equivalently the global GL twist class.

## 5. Finite-place compatibility

Fix a corresponding pair \((\bar r,[\pi])\) and choose a representative \(\pi\) of its GL twist class.

### 5.1. The actual local correction

Let \(v\) be a finite place of \(F\). Choose an admissible auxiliary field \(E'=FK\) for which \(K\) splits at the rational prime below \(v\). For every \(w\mid v\) one then has \(E'_w=F_v\).

Let \(R_{E'}\) be the absolutely irreducible geometric lift constructed in §3. Apply §2 over \(E'/F\) with its actual correcting character \(\mu_2\), obtaining a descent \(\pi_{E',0}\).

By §4 there is an \(F\)-Hecke character \(\lambda\) such that
\[
\pi_{E',0}\simeq\pi\otimes\lambda.
\]
Define
\[
\kappa_{E'}=
\mu_2(\lambda\circ N_{E'/F}).
\]
We obtain the exact equality
\[
\Pi(R_{E'})
\simeq
\mathrm{BC}_{E'/F}(\pi)\otimes\kappa_{E'}.
\tag{8}
\]

The transported character \(\mu'\) of (6) controls the construction over \(L\). Equation (8) uses the correcting character for the actual extension to \(E'\) and accounts for the chosen representative of the global twist class.

At the split place \(w\),
\[
\Pi(R_{E'})_w\simeq\pi_v\otimes\kappa_{E',w}.
\tag{9}
\]
The split-place base-change identity holds even for ramified \(\pi_v\). See the cyclic local algebra discussion in [Badulescu–Henniart, §4](https://arxiv.org/pdf/1605.06948#page=17), their [Theorem E](https://arxiv.org/pdf/1605.06948#page=20), and [Proposition 6.1](https://arxiv.org/pdf/1605.06948#page=21) for character twists.

### 5.2. Full finite-place comparison

Assume now that the GL correspondence includes local–global compatibility after Frobenius semisimplification at every finite place, with the potentially semistable comparison at places above \(\ell\). The simultaneous comparison of Weil action and monodromy is modeled by the [pinned WD definitions](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L25-L32) and [compatibility clause](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L93-L101).

Write
\[
\iota\,\mathrm{WD}
\bigl(R_{E'}|_{\Gamma_{E'_w}}\bigr)^{F\text{-ss}}
=(W_v,N_v).
\]
Equation (9) identifies this GL parameter with the local parameter of \(\pi_v\) twisted by the character corresponding to \(\kappa_{E',w}\).

After projectivization, the common local parameter is
\[
\boxed{
(qW_v,dq(N_v)).
}
\]

A change of geometric linear lift over \(F_v\) introduces a geometric scalar character, by the same Hom-space argument as in §2. A one-dimensional Weil–Deligne representation has zero monodromy, and scalar twisting leaves the monodromy of the tensor product unchanged. Thus the projective comparison is independent of all local lifting choices.

The local restriction construction for the split group identifies the constituents of \(\pi_v|_{\mathrm{SL}_n(F_v)}\) with the packet attached to this projective parameter. See [Aubert–Baum–Plymen–Solleveld, §3 and Theorem 3.3(b)](https://www.math.ru.nl/~solleveld/innerFormsSLn.pdf#page=15).

Consequently the asserted comparison holds at every finite place, including ramified places and places above \(\ell\). It determines the common local parameter of the restriction constituents.

### 5.3. The weak comparison

Suppose instead that only the almost-everywhere GL comparison is available.

Choose \(m\) admissible auxiliary quadratic extensions \(E'_1,\ldots,E'_m\) jointly linearly disjoint over \(F\). For each one, remove the finite exceptional set for its GL matching, character ramification and base change.

Outside the union of these finite sets, any place \(v\) splitting in at least one \(E'_i/F\) satisfies
\[
\iota\bar r(\operatorname{Frob}_v)^{\mathrm{ss}}
\sim
q\bigl(\operatorname{Sat}(\pi_v)\bigr),
\]
where conjugacy is taken in \(\mathrm{PGL}_n(\mathbf C)\).

The compositum has Galois group \((\mathbf Z/2\mathbf Z)^m\). The places inert in all \(m\) extensions correspond to a single element of this group. Chebotarev gives their natural and Dirichlet densities as \(2^{-m}\).

The exceptional set for projective matching therefore has upper natural and upper Dirichlet density at most \(2^{-m}\) for every \(m\). Both upper densities vanish.

This proves density-one matching. The exceptional sets for the underlying GL comparisons can vary with the auxiliary field, so this argument alone gives no cofinite matching assertion.

## 6. The lifting obstruction

The construction also gives a character criterion for geometric liftability over the original field.

Let \(E/F\) be an initial cyclic lifting field, let \(r_E\) be its geometric lift, and let \(\mu\) solve (4).

**Proposition.** A geometric linear lift of \(\bar r\) over \(F\) exists if and only if
\[
\boxed{
\mu=\kappa\cdot(\lambda\circ N_{E/F})
}
\tag{10}
\]
for an algebraic Hecke character \(\kappa\) of \(E\) and an arbitrary Hecke character \(\lambda\) of \(F\).

**Proof.** Suppose a geometric global lift exists. After conjugation its restriction to \(\Gamma_E\) has the form \(r_E\otimes\gamma\) for a geometric character \(\gamma\). Its ordinary conjugation relation gives
\[
1=\delta\,\gamma^s/\gamma.
\]
Consequently \(\mu\gamma_{\mathbf C}\) is invariant and descends by cyclic character descent. This gives (10) with \(\kappa=\gamma_{\mathbf C}^{-1}\).

Conversely, suppose (10) holds. The twist \(r_E\otimes\kappa_\ell^{-1}\) has an ordinary intertwiner \(T\) for the conjugation action of \(s\). The original projective extension supplies the scalar power relation. Rescaling \(T\) gives a linear extension to \(\Gamma_F\), which is geometric by finite descent. This argument also applies to reducible \(r_E\). \(\square\)

### 6.1. An exponent bound

Write \(X(D)\) for the group of Hecke characters of \(D\) and \(X_{\mathrm{alg}}(D)\) for its algebraic subgroup. Consider the obstruction class
\[
[\mu]\in
\frac{X(E)}
{X_{\mathrm{alg}}(E)\cdot N_{E/F}^{*}X(F)}.
\]
Changing the geometric lift or the solution of (4) leaves this class unchanged.

**Corollary.** The order of \([\mu]\) divides \(\gcd(2,n,d)\), where \(d=[E:F]\). In particular, if \(n\) or \(d\) is odd, the projective parameter already admits a geometric linear lift over \(F\).

**Proof.** The character \(\beta\) of §3 shows that \(\mu^d\) is algebraic modulo a norm pullback.

Let \(\omega_r\) be the algebraic Hecke counterpart of \(\det r_E\). Taking determinants in (1) gives
\[
\frac{\omega_r^\sigma}{\omega_r}
=
\left(\frac{\mu^\sigma}{\mu}\right)^n.
\]
Thus \(\mu^n/\omega_r\) is invariant and descends through the norm. This proves that both \(d\) and \(n\) annihilate the obstruction.

It remains to check the exponent-two bound. Use the unitary normalization and the notation of the character transport lemma.

If \(D_0\) is CM, its embeddings already occur in conjugate pairs. The construction of §3.1 can be applied directly with \(J=D_0\) and \(E'=F\). It produces a character of \(F\) for which the quotient of \(\mu\) by its norm pullback is algebraic.

If \(D_0\) is totally real, the descended residues are fixed by conjugation and antisymmetric. Therefore
\[
2x_b\in\mathbf Z
\]
for every embedding \(b\).

Prescribe the infinity exponents \(A_a/d\) on \(F\). At any complex place their angular difference is integral because
\[
\frac{A_a-A_{\bar a}}d
=
a_b-a_{\bar b}-2x_b\in\mathbf Z.
\]
At a real place the exponent is purely imaginary and one may choose the trivial sign. The \(d\)-th power of this infinity character agrees with that of \(\alpha\) up to finite signs. The unit criterion gives a unitary Hecke character \(\lambda_0\) of \(F\) with these exponents.

The square of \(\mu/(\lambda_0\circ N_{E/F})\) has integral exponents \(2x_b\) and is algebraic. This proves the bound. \(\square\)

## 7. A strict mixed-parity example

Take
\[
F=\mathbf Q(\sqrt5),\qquad M=F(i).
\]
Let \(c\) denote the nontrivial automorphism of \(M/F\).

Choose a unitary Hecke character \(\theta\) of \(M\) with zero radial exponents and angular exponents \(1,0\) at the two complex places. Such a character exists by [Patrikis, Lemma 2.3.1](https://arxiv.org/pdf/1207.6724#page=29), since a finite-index subgroup of the CM units consists of totally positive units of the totally real subfield.

This is the mixed-parity automorphic-induction construction of [Patrikis, Example 2.5.3](https://arxiv.org/pdf/1207.6724#page=40). The present choice includes a singular archimedean place.

Put
\[
b=\theta/\theta^c.
\]
Its angular exponents are \(2,0\). Hence \(b\) is algebraic and of infinite order. Let \(b_\ell\) be its geometric Galois character.

Choose an order-two complex conjugation in \(\Gamma_F\) inducing \(c\), denoted by the same letter. Define
\[
\bar r|_{\Gamma_M}
=
q\begin{pmatrix}
1&0\\
0&b_\ell
\end{pmatrix},
\qquad
\bar r(c)
=
q\begin{pmatrix}
0&1\\
1&0
\end{pmatrix}.
\]

These formulas define a projective representation because \(b_\ell^c=b_\ell^{-1}\). It is geometric by finite descent. It is absolutely projectively irreducible because the two distinct invariant lines over \(M\) are exchanged by \(c\).

### 7.1. Failure of geometric liftability over \(F\)

For the displayed linear lift \(r_M\), let
\[
T=\begin{pmatrix}0&1\\1&0\end{pmatrix}.
\]
Direct calculation gives
\[
r_M^c
=
\begin{pmatrix}1&0\\0&b_\ell^{-1}\end{pmatrix}
=
b_\ell^{-1}Tr_MT^{-1}.
\]
Thus \(\delta=b_\ell^{-1}\) and \(\mu=\theta\) is the correcting character.

An algebraic Hecke character of a CM field has angular exponents of constant parity. Indeed, if its labeled integral exponents are \(p_j,q_j\), their sums have common weight, and
\[
p_j-q_j\equiv p_j+q_j\pmod 2.
\]
See [Patrikis, Definition 2.3.2](https://arxiv.org/pdf/1207.6724#page=29) and the Weil–Artin infinity-type theorem.

A norm pullback from \(F\) contributes zero angular exponents. Since the angular exponents of \(\theta\) are \(1,0\), equation (10) is impossible.

Therefore \(\bar r\) has no geometric linear lift over \(F\). Its obstruction class has order exactly two.

### 7.2. An irreducible geometric lift over an auxiliary field

Choose an imaginary quadratic \(K/\mathbf Q\) disjoint from \(M\), and let
\[
E'=FK,\qquad L=ME'.
\]
Choose a unitary character \(\theta'\) of \(E'\) with zero radial exponents and the corresponding angular exponents \(1,0\), indexed by the two real embeddings of \(F\).

The character
\[
\nu=
\frac{\theta'\circ N_{L/E'}}
     {\theta\circ N_{L/M}}
\]
is algebraic. At every embedding of \(L\), the two pulled-back exponents either coincide or differ by an integer, since their angular exponents have matching parity.

Consider
\[
R_{E'}=
\operatorname{Ind}_{\Gamma_L}^{\Gamma_{E'}}\nu_\ell .
\]
For \(u\in\Gamma_{E'}\) inducing \(c\) on \(M\), one has
\[
\nu^u/\nu=b|_L.
\]
Consequently
\[
R_{E'}|_{\Gamma_L}
\simeq
\nu_\ell
\begin{pmatrix}1&0\\0&b_\ell|_{\Gamma_L}\end{pmatrix}.
\]
The ratio of the two inducing characters remains nontrivial, so \(R_{E'}\) is irreducible. It is geometric by finite induction.

The image of \(u\) in the induced representation is anti-diagonal. Diagonal conjugation changes the ratio of its two off-diagonal entries by an arbitrary square. Over \(\overline{\mathbf Q}_\ell\) one can therefore align its projective image with \(\bar r(u)\) while preserving the diagonal restriction. This proves
\[
qR_{E'}\simeq\bar r|_{\Gamma_{E'}}.
\]

### 7.3. The automorphic twist class

The corresponding automorphic class is represented by
\[
\pi=\operatorname{AI}_{M/F}(\theta^{-1}).
\]
Quadratic automorphic induction is cuspidal because \(\theta^{-1}\) is not invariant under \(c\). See [Jacquet–Langlands, Proposition 12.1](https://publications.ias.edu/sites/default/files/Automorphic-forms-on-GL2.pdf#page=203).

The induction and base-change identities at unramified places give
\[
\mathrm{BC}_{E'/F}(\pi)\otimes\theta'
\simeq
\operatorname{AI}_{L/E'}(\nu).
\]
Indeed, restriction of the induced two-dimensional local parameter to \(E'\) gives induction of the restricted character from \(L\), and twisting multiplies that inducing character by \(\theta'\circ N_{L/E'}\). Isobaric strong multiplicity one gives the global identity.

The right-hand side is cuspidal because \(\nu^u/\nu=b|_L\) is nontrivial. It is \(L\)-algebraic because its archimedean parameters are induced from the algebraic character \(\nu\). By unramified matching and uniqueness, it is the GL partner of \(R_{E'}\).

To identify the global projective parameter, let \(\bar r'\) be the inverse image of this automorphic twist class under the theorem. The preceding calculation applies for every admissible auxiliary field \(E'\). It gives
\[
\bar r'|_{\Gamma_{E'}}\simeq\bar r|_{\Gamma_{E'}}.
\]
Choose one such \(E'\) disjoint over \(F\) from the component field of the joint Zariski closure of \((\bar r,\bar r')(\Gamma_F)\). The joint image of \(\Gamma_{E'}\) is then Zariski dense in that closure. A single conjugator identifying the two restricted projective representations identifies the two coordinate projections on the closure, hence on all of \(\Gamma_F\).

This last comparison is necessary because the projective restriction over one quadratic field can admit more than one extension.

At a good place inert in \(M/F\), the projective Frobenius eigenvalue ratio is \(-1\) on both sides, as follows directly from the anti-diagonal induction matrices.

## 8. Scope

The correspondence gives a bijection for cyclically potentially liftable, absolutely projectively irreducible parameters. Its automorphic target retains the global Hecke twist class through the embedded cuspidal restriction space.

The only conjectural arithmetic input in the global argument is the stated classical GL reciprocity in ranks \(n\) and one. The stronger finite-place conclusion uses the corresponding strong GL compatibility hypothesis. The remaining ingredients are cyclic and solvable base change, rank-one class field theory, the infinity-type theory of Hecke characters, and the published restriction results.

The argument makes no assertion of geometric linear liftability for arbitrary projective parameters, no classification of unrestricted \(\mathrm{SL}_n\) packets, and no reconstruction of global twist classes from abstract local packets alone. It is a conditional mathematical deduction, with no claim of an end-to-end formal verification.
