# An endoscopic extension of conditional split \(G_2\) reciprocity

## 1. The family

Let \(F\) be a number field and let \(\pi_1,\pi_2\) be cuspidal automorphic representations of \(\mathrm{PGL}_2(\mathbf A_F)\). Assume that both are nondihedral and that neither is a character twist of the other.

Put
\[
A=\operatorname{Ad}(\pi_1),\qquad
C=\operatorname{Ad}(\pi_2),\qquad
B=\pi_1\boxtimes\pi_2^\vee.
\]

Then \(A,C\) are distinct self-dual cuspidal representations of \(\mathrm{GL}_3\), and \(B\) is a self-dual cuspidal representation of \(\mathrm{GL}_4\). All three have trivial central character.

These facts follow from [Gelbart–Jacquet, Theorem 9.3](https://www.math.columbia.edu/~hj/Forms%20on%20GL%282%29%20and%20GL%283%29.pdf#page=65), [Ramakrishnan, Theorem M](https://arxiv.org/pdf/math/0007203#page=10), and [Ramakrishnan, Theorem 4.1.2](https://arxiv.org/pdf/math/0007203#page=46).

The dual endoscopic embedding is
\[
j:\mathrm{SO}_4(\mathbf C)
=
\frac{\mathrm{SL}_{2,l}(\mathbf C)\times
      \mathrm{SL}_{2,s}(\mathbf C)}
{\Delta\mu_2}
\hookrightarrow G_2(\mathbf C),
\]
where \(l,s\) denote an orthogonal long and short root.

Its restriction of the standard representation is
\[
r_7|_{\mathrm{SO}_4}
=
(\mathbf2_l\otimes\mathbf2_s)
\oplus
(\mathbf1_l\otimes\operatorname{Sym}^2\mathbf2_s).
\tag{1}
\]

Choose the refinement assigning \(\pi_1\) to the short-root factor. The expected standard transfer is consequently
\[
\boxed{\Pi=A\boxplus B.}
\tag{2}
\]

Interchanging the factors gives the generally different transfer \(C\boxplus B\).

The ordering and the corresponding half-exterior-square representation are explicit in [Takanashi, §20, Lemma 20.1](https://arxiv.org/pdf/2609.19439#page=33).

## 2. Exact exterior-cube criterion

### Proposition 2.1

Let \(D\) be any self-dual cuspidal representation of \(\mathrm{GL}_3(\mathbf A_F)\) with trivial central character. For a sufficiently large finite set \(S\), define
\[
\Pi_D=D\boxplus B.
\]
Then the pole order of its partial exterior-cube \(L\)-function at \(s=1\) is
\[
\boxed{
\operatorname{poleord}_{s=1}
L^S(s,\Pi_D,\wedge^3)
=
1+\mathbf1_{D\simeq A}+\mathbf1_{D\simeq C}.
}
\tag{3}
\]

In particular, the pole has order two for \(D=A,C\) and order one otherwise.

**Proof.** The unramified representation identities are
\[
\wedge^2D=D,\qquad
\wedge^3D=1,\qquad
\wedge^2B=A\oplus C,\qquad
\wedge^3B=B.
\]
For the third identity use
\[
\wedge^2(U\otimes W)
=
(\operatorname{Sym}^2U\otimes\det W)
\oplus
(\det U\otimes\operatorname{Sym}^2W)
\]
with determinant-one two-dimensional inputs.

Expanding the exterior cube gives
\[
\begin{aligned}
\wedge^3(D\oplus B)
&=\wedge^3D
 \oplus(\wedge^2D\otimes B)
 \oplus(D\otimes\wedge^2B)
 \oplus\wedge^3B\\
&=1\oplus(D\otimes B)
 \oplus(D\otimes A)
 \oplus(D\otimes C)
 \oplus B.
\end{aligned}
\]
The dimensions sum to \(1+12+9+9+4=35\).

Hence
\[
\begin{aligned}
L^S(s,\Pi_D,\wedge^3)
={}&\zeta_F^S(s)L^S(s,B)
L^S(s,D\times B)\\
&\cdot L^S(s,D\times A)
L^S(s,D\times C).
\end{aligned}
\tag{4}
\]

Rankin–Selberg theory gives a simple pole for each contragredient pair of equal-degree cuspidal factors. The remaining factors are holomorphic and nonzero at \(1\), by [Shahidi’s nonvanishing theorem](https://www.math.purdue.edu/~fshahidi/articles/Shahidi%20%5B1980%2C%203pp%5D---On%20nonvanishing%20of%20L-functions.pdf) or [Brumley, Theorem 5](https://arxiv.org/pdf/math/0306052#page=2).

The removed local factors do not alter the order. The strict bounds on inducing exponents for unitary cuspidal representations give pairwise exponents greater than \(-1\). See [Blomer–Brumley, p. 2](https://arxiv.org/pdf/1003.0559#page=2).

Since \(A\not\simeq C\), formula (3) follows. ∎

### Proposition 2.2 — The obstruction is exact

If \(\Pi_D\) has almost-everywhere Satake parameters in \(r_7(G_2(\mathbf C))\), then
\[
D\simeq A\quad\text{or}\quad D\simeq C.
\]

**Proof.** Every seven-dimensional standard \(G_2\)-module satisfies
\[
\wedge^3V\simeq V\oplus\operatorname{Sym}^2 V.
\]
Consequently the proposed exceptional factorization forces
\[
L^S(s,\Pi_D,\wedge^3)
=
L^S(s,\Pi_D)L^S(s,\Pi_D,\operatorname{Sym}^2).
\tag{5}
\]

Both \(D\) and \(B\) are of orthogonal type. Indeed,
\[
L^S(s,D,\wedge^2)=L^S(s,D),
\]
and
\[
L^S(s,B,\wedge^2)=L^S(s,A)L^S(s,C).
\]
These factors are finite and nonzero at \(1\). The Rankin–Selberg products of each representation with itself have simple poles there. Thus both symmetric-square factors have simple poles.

The mixed factor \(L^S(s,D\times B)\) is nonzero and holomorphic at \(1\), as are the two standard factors. The right side of (5) therefore has a pole of order two.

Proposition 2.1 forces \(D=A\) or \(D=C\). ∎

This gives a precise counterexample to extending the Hundley–Liu pole criterion by simply allowing noncuspidal degree-seven inputs. Every \(D\) in Proposition 2.1 gives a pole. Only the two specified blocks can yield exceptional Satake data.

## 3. Generic cuspidal existence

The required descent in this family is the published lifting of David Ginzburg, [*On the lifting from \(\mathrm{PGL}_2\times\mathrm{PGL}_2\) to \(G_2\)*, IMRN 2005, pp. 1499–1518](https://doi.org/10.1155/IMRN.2005.1499).

The exact form needed is the following.

**(G)** For distinct cuspidal \(\mathrm{PGL}_2\) representations \(\pi_1,\pi_2\), the ordered endoscopic embedding produces a globally generic cuspidal representation of split \(G_2\) with the corresponding almost-everywhere Satake family.

[Takanashi, §33, p. 80](https://arxiv.org/pdf/2609.19439#page=80) explicitly attributes this statement to Ginzburg’s Theorem 2.1 and equation (2.45).

Applying (G) in the two orders supplies globally generic cuspidal representations with standard transfers
\[
A\boxplus B,\qquad C\boxplus B.
\]
They are inequivalent by general-linear uniqueness of cuspidal support.

**Source qualification.** I verified the original publication and its abstract, and the precise theorem-level restatement in Takanashi. The original full article was inaccessible through the available sources. I therefore retain (G) explicitly in the theorem below. The newer global multiplicity formula in Takanashi’s Theorem 33.1 is not required for the argument.

## 4. The extension theorem

### Theorem 4.1

Retain the hypotheses on \(\pi_1,\pi_2\). Assume the normalized archimedean infinitesimal-character entries of \(A,B,C\) are integral, not merely their pairwise differences. Use (G), the global minimal-kernel input **(K)**, and the symplectic classification input **(A)** of the preceding manuscript.

Then each of \(A\boxplus B\) and \(C\boxplus B\) is the weak standard transfer of a unique isomorphism class of globally generic cuspidal representations of split \(G_2(\mathbf A_F)\).

For the ordered lift \(\sigma_1\), one has
\[
r_7\phi_{\sigma_{1,v}}
\simeq
\operatorname{rec}_v(A_v)\oplus\operatorname{rec}_v(B_v)
\qquad\text{at every place }v.
\tag{6}
\]
The corresponding assertion holds for \(\sigma_2\) with \(C\) replacing \(A\).

Among the transfers \(D\boxplus B\) of Proposition 2.1 these are exactly the globally generic cuspidal exceptional transfers.

**Proof.**

Existence is Section 3. Necessity is Proposition 2.2. We explain the modifications to the all-place proof.

### 4.1. Cuspidality of the exceptional theta lift

Let \(\sigma\) be any globally generic cuspidal representation with weak standard transfer \(A\boxplus B\).

[Savin’s global nonvanishing theorem A.9](https://arxiv.org/pdf/1909.05933#page=28) gives a nonzero globally generic \(E_7\)-theta lift to \(\mathrm{PGSp}_6\).

Suppose that some proper constant term is nonzero. Pull back an appropriate right translate to \(\mathrm{Sp}_6\) and choose a proper standard parabolic minimal with nonzero raw constant term.

Use the [full Levi extraction argument in the preceding manuscript](split-g2-all-places.md#5-cuspidality-of-the-exceptional-theta-lift). In particular use the generalized-exponent decomposition and twisted split-center action of [Bernstein–Lapid, §6.2](https://arxiv.org/pdf/1911.02342#page=16). A maximal nonvanishing product of twisted differences produces a genuine exponent retaining every good-place Hecke eigenvalue.

The normalized Levi realization is
\[
C(m)=\delta_P(m)^{-1/2}\Phi'(mk).
\]
Its relative Satake transform is
\[
\mathcal S_MT(m)
=
\delta_P(m)^{1/2}\int_{N(F_v)}T(mn)\,dn
\]
by [Savin–Woodbury, Lemma 2.2](https://arxiv.org/pdf/1301.4542#page=4).

Projecting onto a nonzero cuspidal Levi constituent, retaining its central exponent, gives standard support
\[
\Pi_0\boxplus
\bigboxplus_i(\rho_i\boxplus\rho_i^\vee),
\qquad i\text{ nonempty}.
\tag{7}
\]
The smaller symplectic transfer \(\Pi_0\) exists by [Cai–Friedberg–Kaplan, Theorem 0.1](https://arxiv.org/pdf/1802.02637#page=2).

But \(A\boxplus B\) is multiplicity-free, with two individually self-dual cuspidal blocks of different degrees.

Every pair in (7) consists either of two distinct dual blocks of equal degree or of a repeated self-dual block. Neither can occur in \(A\boxplus B\). [Jacquet–Shalika, Theorem 4.4](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=34) gives the contradiction.

Thus the exceptional theta lift is cuspidal.

This is the useful replacement for the preceding paper’s degree-seven cuspidality hypothesis. **Multiplicity-free individually self-dual support already excludes the required proper Levi support.**

### 4.2. The symplectic parameter

Choose a cuspidal theta constituent and an automorphic constituent \(\tau\) of its restriction to \(\mathrm{Sp}_6\), using [Labesse–Schwermer, Theorem 5.2.1](https://arxiv.org/pdf/1812.03033#page=11).

Uniqueness of general-linear support forces the global Arthur parameter to be
\[
\boxed{\Psi=A[1]\boxplus B[1].}
\tag{8}
\]
Both blocks are orthogonal and occur exactly once. This is a discrete generic symplectic parameter.

The length-one conclusion follows because a longer Arthur block would introduce distinct real norm twists of the same underlying cuspidal representation, inconsistent with the prescribed support.

### 4.3. Finite localization

Put
\[
R_v=\operatorname{rec}_v(A_v)\oplus\operatorname{rec}_v(B_v).
\]

The standard inducing exponents of both cuspidal blocks have absolute value strictly less than \(1/2\). Therefore the adjoint Artin factor
\[
L(s,\wedge^2R_v)
\]
is regular at \(1\). One can see this directly by decomposing into Weil–Deligne summands. Every pair of real exponents has sum greater than \(-1\), and the Deligne factors only contribute nonnegative shifts to the relevant local \(L\)-arguments.

[Gan–Ichino, Proposition B.1](https://arxiv.org/pdf/1409.6824#page=57) thus makes the ordinary symplectic packet generic. [Heiermann, Theorem 3.2](https://arxiv.org/pdf/1504.04524#page=10) makes every associated standard module irreducible, including the one giving the actual restriction constituent.

The shifts on the adjoint Artin factor are $x_i+x_j+(d-1)/2>-1$ for the relevant Deligne summands of length $d$. Using [Arthur’s extended local induction formula, reproduced in (2.4)](https://arxiv.org/pdf/2201.10539#page=14), the localization of (8) consequently has ordinary parameter \(R_v\), retaining its Deligne \(\mathrm{SL}_2\).

The local theta quotient and [Gan–Savin, Main Theorem (iv)(b)](https://arxiv.org/pdf/2209.07346#page=2) give (6). Generic uniqueness is covered by [Gan–Savin §3.4](https://arxiv.org/pdf/2209.07346#page=12) for nondiscrete parameters, [Proposition 3.2](https://arxiv.org/pdf/2209.07346#page=13) for the discrete spade and club families and [Proposition 8.1](https://arxiv.org/pdf/2209.07346#page=23) for the diamond family. This covers residue characteristic \(3\); the separate qualification concerns full internal packet labels.

### 4.4. Archimedean localization

[Cai–Friedberg–Kaplan, Remark 4.9](https://arxiv.org/pdf/1802.02637#page=41) supplies the actual archimedean standard transfer of \(\tau\).

The two algebraic cuspidal blocks are tempered at infinity by integral infinitesimal character and the strict real-exponent bound. The normalized general-linear induction of their tempered data is irreducible and realizes the direct-sum parameter.

The preceding manuscript’s archimedean argument now applies unchanged. Its inputs are the actual local exceptional theta pairing, the center map
\[
T(x,y)=(x+2y,x+y,y),
\]
the bounded standard parameter, and integrality. None of its real radial exclusions, real sign comparisons, or complex simultaneous Weyl-position arguments requires irreducibility of the seven-dimensional parameter.

Hence (6) holds at every infinite place as well.

[Griess’s strong control of fusion](https://doi.org/10.1007/BF01884298) and local generic uniqueness identify the local representation at every place, proving global uniqueness. ∎

## 5. Arithmetic realization and genuine \(G_2\)-irreducibility

Assume the classical reciprocity and exact finite comparison inputs for the degree-three and degree-four cuspidal blocks under consideration.

Let
\[
R_A,\quad R_C,\quad R_B
\]
be their geometric Galois partners.

The unramified representation identity
\[
\wedge^2B=A\boxplus C
\]
gives by Chebotarev and semisimplicity
\[
\wedge^2R_B\simeq R_A\oplus R_C.
\tag{9}
\]

Since \(R_B\) is irreducible and self-dual, it preserves a symmetric or alternating form. Equation (9) excludes an invariant alternating form. Its determinant is trivial. We obtain
\[
R_B:\Gamma_F\longrightarrow\mathrm{SO}_4(\overline{\mathbf Q}_\ell).
\]

Choose the orientation for which the positive half-exterior-square representation is \(R_A\). Composing with the endoscopic embedding gives
\[
\rho_1:\Gamma_F\longrightarrow G_2(\overline{\mathbf Q}_\ell),
\qquad
r_7\rho_1=R_A\oplus R_B.
\tag{10}
\]
The other orientation gives \(\rho_2\) with standard representation \(R_C\oplus R_B\).

Both are genuinely \(G_2\)-irreducible. Indeed, a subgroup contained in a proper parabolic of \(G_2\) stabilizes a line or a two-dimensional subspace in the standard representation. The irreducible blocks of (10) have dimensions three and four, so no such subspace exists.

In fact, the centralizer of the image in \(G_2\) has order two. Schur’s lemma bounds the centralizer in \(\mathrm{SO}_7\) by the independent scalar signs compatible with determinant one. These are the identity and the sign acting trivially on the three-dimensional block and negatively on the four-dimensional block. Both belong to the endoscopic subgroup.

The arithmetic compatibility is
\[
r_7\phi_{\sigma_{1,v}}
\simeq
\iota\,\mathrm{WD}\bigl((R_A\oplus R_B)|_{\Gamma_{F_v}}\bigr)^{F\text{-ss}},
\]
and similarly for \(\sigma_2\).

This extends the previous arithmetic range to a genuine elliptic endoscopic locus using degree-three and degree-four arithmetic inputs.

## 6. An explicit level-one control

Over \(\mathbf Q\), take the normalized eigenforms
\[
f=\Delta,\qquad g=E_4\Delta
\]
of weights \(12\) and \(16\).

They are nondihedral and cannot be character twists of one another, as their archimedean discrete-series indices differ. Their unitary automorphic representations have trivial central character and are unramified at every finite prime.

Write
\[
D_j=\operatorname{Ind}_{W_{\mathbf C}}^{W_{\mathbf R}}(z/|z|)^j.
\]
The local input parameters at infinity are \(D_{11}\) and \(D_{15}\). Thus
\[
\begin{aligned}
A_\infty&=D_{22}\oplus\epsilon,\\
C_\infty&=D_{30}\oplus\epsilon,\\
B_\infty&=D_{26}\oplus D_4.
\end{aligned}
\]

The two standard archimedean parameter sets are therefore

| Ordered input | Positive standard weights | Exterior-cube pole order |
|---|---|---:|
| \((\Delta,E_4\Delta)\) | \(13,11,2\) | 2 |
| \((E_4\Delta,\Delta)\) | \(15,13,2\) | 2 |

Both are regular integral \(G_2\)-types. In the first case \(13=11+2\), and in the second \(15=13+2\).

The corresponding arithmetic normalization can be written without choosing a half-Tate twist. If \(R_f,R_g\) are the classical weight-\(12\) and weight-\(16\) Galois representations, write \(\delta\) for the character whose geometric Frobenius value is \(p\), using the realization with determinants \(\delta^{11}\) and \(\delta^{15}\). Set
\[
X_f=R_f\otimes\delta^{-5},
\qquad
X_g=R_g\otimes\delta^{-7}.
\]
Then both have determinant \(\delta\). The ordered seven-dimensional representation is
\[
\operatorname{Ad}^0X_f\oplus\operatorname{Hom}(X_g,X_f).
\]
The common scalar normalization disappears in both constructions.

## 7. Exact limit of the extension

The mechanism above depends essentially on the shape of the standard support.

| Standard support | Exterior-cube pole at \(1\) | Proper symplectic Levi excluded? |
|---|---:|---|
| Cuspidal degree seven of \(G_2\)-type | Simple in the orthogonal cuspidal case | Yes |
| \(A\boxplus B\) or \(C\boxplus B\) | Double | Yes |
| Unrelated \(D\boxplus B\) | Simple | Yes, but exceptional Satake compatibility fails |
| \(1\boxplus\tau\boxplus\tau^\vee\), \(\tau\) nonselfdual cuspidal of degree three with trivial central character | Triple | No |

The final row is the contrasting split \(\mathrm{PGL}_3\) endoscopic locus. The Siegel Levi \(\mathrm{GL}_3\subset\mathrm{Sp}_6\) contributes exactly that support. The preceding cuspidality argument cannot extend to that case.

For the chosen \(\mathrm{SO}_4\) locus, the theorem survives with the explicitly named inputs. The degree-seven cuspidality requirement is replaced by an exact multiplicity-free orthogonal support condition, together with Ginzburg’s endoscopic existence theorem.

This is a conditional mathematical proof, not an end-to-end Lean formalization.
