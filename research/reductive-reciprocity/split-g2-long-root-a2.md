# The long-root \(A_2\) family for split \(G_2\)

## Abstract

Let \(F\) be a number field and let \(\tau\) be a nonselfdual cuspidal automorphic representation of \(\mathrm{PGL}_3(\mathbf A_F)\). The split \(E_6\) exceptional theta correspondence realizes a globally generic cuspidal representation of split \(G_2(\mathbf A_F)\) with standard transfer
\[
\mathbf1\boxplus\tau\boxplus\tau^\vee.
\]
Using the global generic-extension theorem of Takanashi and the local correspondence of Gan–Savin, we obtain the full Weil–Deligne parameter at every finite place. The associated exterior-cube \(L\)-function has a pole of order three at \(1\).

The same standard family forces proper support for the exceptional \(E_7\) lift to \(\mathrm{PGSp}_6\). We identify its unique possible minimal support as the Siegel Levi at exponent zero. Under explicitly stated kernel and classification hypotheses, normalized extraction of this constant term gives finite local comparison for every globally generic cuspidal representative of the weak family. Integral archimedean parameters give an additional all-place comparison and uniqueness result.

We give an explicit arithmetic family arising from totally real Galois extensions with group \(C_7\rtimes C_3\).

## 1. The direct exceptional lift

Let \(G\) denote split \(G_2\) over \(F\). Write
\[
j:\mathrm{SL}_3(\mathbf C)\hookrightarrow G_2(\mathbf C)
\]
for the long-root inclusion and
\[
r_7:G_2(\mathbf C)\hookrightarrow\mathrm{SO}_7(\mathbf C)
\]
for the standard representation.

For the defining representation \(U\) of \(\mathrm{SL}_3(\mathbf C)\),
\[
r_7\circ j\simeq\mathbf1\oplus U\oplus U^\vee.
\tag{1}
\]
The outer automorphism interchanging \(U\) and \(U^\vee\) is realized by the normalizer of \(\mathrm{SL}_3\) in \(G_2\). See [Savin–Woodbury, §4.2.2](https://arxiv.org/pdf/1301.4542#page=12) and [Gan–Savin, Lemma 2.4(i)](https://arxiv.org/pdf/2209.07346#page=9).

Throughout, \(\tau\) is a cuspidal automorphic representation of \(\mathrm{PGL}_3(\mathbf A_F)\), viewed as a representation of \(\mathrm{GL}_3(\mathbf A_F)\) with trivial central character. We assume
\[
\tau\not\simeq\tau^\vee
\]
and put
\[
\Lambda=\mathbf1\boxplus\tau\boxplus\tau^\vee.
\tag{2}
\]
All local correspondences, parabolic inductions and Satake parameters use their normalized conventions.

### Theorem 1 — Generic cuspidal existence and finite localization

Use the split \(E_6\) global theta theorem in the generic-extension formulation of [Takanashi, Definition 17.4 and Theorem 17.5](https://arxiv.org/pdf/2609.19439v5#page=29).

There exists a globally generic cuspidal representation \(\sigma\) of \(G(\mathbf A_F)\) with weak standard transfer \(\Lambda\).

Every globally generic cuspidal representation receiving nonzero projection from this theta space satisfies
\[
\boxed{
\begin{aligned}
\phi_{\sigma_v}&\sim_{G_2(\mathbf C)}j\circ\phi_{\tau_v},\\
r_7\circ\phi_{\sigma_v}
&\simeq\mathbf1\oplus\phi_{\tau_v}
                 \oplus\phi_{\tau_v}^\vee
\end{aligned}}
\tag{3}
\]
at every finite place \(v\).

The assertion includes the Deligne \(\mathrm{SL}_2\), nontempered local components, and residue characteristics \(2\) and \(3\). These generic projections have the same finite local isomorphism classes.

### 1.1. The global generic extension

Let
\[
H^+=\mathrm{PGL}_3\rtimes\langle\iota\rangle,
\]
where \(\iota\) is the pinned inverse-transpose involution.

At a place where \(\tau_v\not\simeq\tau_v^\vee\), take the irreducible induction of the two-element orbit. At every selfdual place take the extension preserving the Whittaker functional. Denote the resulting generic extension by \(\tau^+\).

The latter condition is local at every selfdual place. A product condition on signs alone would be insufficient.

The relevant global construction is the minimal representation of split \(E_6\) for the dual pair \(G\times H^+\). Its published foundation is Gan–Savin, [*Real and global lifts from \(\mathrm{PGL}_3\) to \(G_2\)*, IMRN 2003, pp. 2699–2724](https://doi.org/10.1155/S1073792803130607). The precise generic-extension statement used here is Takanashi’s preprint theorem cited above, with its proof in [§21.2, pp. 37–40](https://arxiv.org/pdf/2609.19439v5#page=37).

That theorem places the theta space \(\Theta(\tau^+)\) in the cuspidal spectrum of \(G\) and gives a nonzero projection to the globally generic cuspidal spectrum.

We record the sign convention and nonvanishing calculation because they are relevant to applying the theorem.

### 1.2. The Whittaker coefficient and its relative sign

Fix a nontrivial additive character
\[
\psi:F\backslash\mathbf A_F\longrightarrow\mathbf C^\times.
\]
Let \(U_3\) be the standard upper unipotent of \(\mathrm{PGL}_3\), and write
\[
\lambda(u)=u_{12}+u_{23}.
\]
The pinned involution preserves \(\psi\circ\lambda\).

For a cusp form \(f\) of \(\tau\) with \(W_f(1)\ne0\), projection at each selfdual place onto the Whittaker-preserving extension retains this value. The corresponding disconnected cusp form can be chosen in the form
\[
F^+(g\eta)=f(g)+f(\iota(g)).
\]
With compatible measures of total component-group volume one,
\[
W^+_{F^+}(1)=2W_f(1)\ne0.
\]

The rank-one coefficient in the minimal representation uses
\[
x_0=E_{12}-E_{23},\qquad
x_0^\#=-E_{13},\qquad
X=(1,x_0,x_0^\#,0).
\]
The global Fourier functional \(L_X\) is nonzero and invariant under the derived stabilizer of \(X\). The local involutions are normalized to fix the corresponding local Fourier functionals. Rational invariance gives the required product of normalization signs. See [Takanashi, §21.2, p. 38](https://arxiv.org/pdf/2609.19439v5#page=38) and [Gan–Savin, §14.3](https://arxiv.org/pdf/2106.06460#page=76).

Put
\[
Y_n=x_0+nx_0^\#.
\]
Direct matrix multiplication gives
\[
u^{-1}Y_nu=Y_{n-\lambda(u)}.
\tag{4}
\]
The rank-one coefficient is invariant under the simultaneous substitution
\[
(h,n)\longmapsto(uh,n+\lambda(u)).
\]

Indeed, the differential of the root-group action in [Takanashi, §21.1](https://arxiv.org/pdf/2609.19439v5#page=37) gives
\[
n(t)X=(1,Y_{-t},x_0^\#,0).
\]
Here \(x_0^\#\times I=-x_0^\#\), and the relevant traces vanish. Consequently \(n(\lambda(u))u\) fixes \(X\). This unipotent element belongs to the derived stabilizer of the decomposable trivector \(X\).

Writing
\[
B_\varphi(h,t)=L_X(n(t)h\cdot\varphi)
\]
therefore gives
\[
B_\varphi(uh,t+\lambda(u))=B_\varphi(h,t).
\]

Use the Whittaker convention
\[
W^+(uh)=\psi(\lambda(u))W^+(h).
\]
The corresponding kernel is
\[
K_\varphi(h)=
\int_{\mathbf A_F}\psi(-t)B_\varphi(h,t)\,dt.
\tag{5}
\]
The substitution \(t=n+\lambda(u)\) gives
\[
K_\varphi(uh)=\psi(-\lambda(u))K_\varphi(h).
\]
Thus \(W^+(h)K_\varphi(h)\) descends to
\[
U_3(\mathbf A_F)\backslash\mathrm{PGL}_3(\mathbf A_F).
\]

Formula (5) records the necessary relative sign in the displayed coordinates. The kernel displayed on p. 39 of Takanashi v5 has \(\psi(t)\), whereas the Whittaker transformation on p. 38 and the orbit formula (4) require \(\psi(-t)\) together. The corresponding choice of simple-root character on \(G\) is available by split torus conjugation.

With this convention the unfolded Whittaker integral is
\[
\int_{U_3(\mathbf A_F)\backslash\mathrm{PGL}_3(\mathbf A_F)}
W^+(h)K_\varphi(h)\,dh .
\tag{6}
\]

Choose data with \(W^+(1)L_X(\varphi)\ne0\). Convolution in the indicated root group by Schwartz data introduces the cutoff
\[
\widehat\Phi\bigl(h^{-1}Y_nh\bigr).
\]

At a good finite place, write
\[
h=\operatorname{diag}(a_1,a_2,a_3)k
\]
modulo \(U_3\), and put \(r=a_2/a_1,\ s=a_3/a_2\). The integral lattice cutoff requires
\[
r,s,nrs\in\mathcal O_v.
\]
Spherical Whittaker support requires \(r^{-1},s^{-1}\in\mathcal O_v\). Thus \(r,s\) are units and \(n\in\mathcal O_v\). The unramified calculation retains the normalized identity contribution.

At the remaining places the centralizer of \(x_0\) in \(\mathrm{PGL}_3\) is
\[
\{1+t x_0+s x_0^2\}=\ker(\lambda)\subset U_3.
\]
A local section near \(x_0\) in its regular nilpotent orbit is
\[
n=0,\qquad
h=\bigl(-Y^2e_3,-Ye_3,e_3\bigr)^{-1}.
\]
The coefficient on the orbit is continuous and nonzero at \(x_0\). After a constant phase rotation, a sufficiently small nonnegative ambient cutoff detects this value. This gives the nonzero Whittaker coefficient in (6).

Cuspidality is supplied separately by the global theta theorem.

### 1.3. Finite local comparison

Choose an irreducible globally generic cuspidal summand \(\sigma\) receiving a nonzero projection. Pair the theta integral with a cusp form of \(\sigma^\vee\). Fix the local factors away from a finite place \(v\) so that the resulting pairing is nonzero.

The resulting local functional is equivariant under \(H^+(F_v)\times G(F_v)\). Smooth admissibility gives a quotient
\[
\Omega_{6,v}^+\twoheadrightarrow
(\tau_v^+)^\vee\boxtimes\sigma_v,
\tag{7}
\]
where \(\Omega_{6,v}^+\) denotes the extended local minimal representation.

There is also a connected-group verification of the extension sign. Restrict the pairing to \(\mathrm{PGL}_3(F_v)\), select a nonzero summand, and apply finite-index Frobenius reciprocity. The resulting representation on the disconnected side is
\[
\operatorname{Ind}_{\mathrm{PGL}_3(F_v)}^{H^+(F_v)}
\tau_v^{(\vee)}.
\]
If \(\tau_v\) is selfdual, this is the sum of its two extensions. Genericity of \(\sigma_v\) forces the positive extension.

[Gan–Savin, *Howe duality and dichotomy for exceptional theta correspondences*, Theorem 8.5(i)–(v)](https://arxiv.org/pdf/2102.00372#page=27) now gives
\[
\sigma_v\simeq\theta(\tau_v^+).
\]

The [second construction of the local Langlands correspondence, Gan–Savin, §3.2](https://arxiv.org/pdf/2209.07346#page=11) assigns \(j\circ\phi_{\tau_v}\) to this split branch. The choice between \(\tau_v\) and \(\tau_v^\vee\) disappears after composition with \(j\) by Lemma 2.4(i).

This proves (3) on the full Weil–Deligne group. In nilpotent-operator notation it gives
\[
N_7=0\oplus N_{\tau_v}\oplus(-{}^tN_{\tau_v}).
\tag{8}
\]
For example, Steinberg input gives
\[
\mathbf1\oplus S_3\oplus S_3
\]
with two nonzero nilpotent blocks of size three.

[Gan–Savin, §§3.4–3.5 and Proposition 3.2](https://arxiv.org/pdf/2209.07346#page=12) give uniqueness of the generic member in the relevant fibers. The residue-characteristic-three qualification in Proposition 3.2 concerns complete internal labeling of certain discrete packets. Equation (3) and generic uniqueness hold at those places.

This completes the proof of Theorem 1. \(\square\)

### 1.4. Scope of the global input

Theorem 1 applies over arbitrary number fields. Its use of Takanashi’s preprint is confined to the generic-extension construction and forward theta theorem. The proof of that theorem occurs in Part IV, independently of the twisted weighted fundamental lemma assumption used for stabilization in Part V.

The published Gan–Savin article supplies the underlying global construction. The precise generic-extension statement and the unfolding reviewed above were checked in Takanashi v5. The full text of the 2003 article was unavailable for an independent check of its Theorem 5.1(i), Proposition 5.2 and §7.

The converse in [Takanashi, Remark 17.6](https://arxiv.org/pdf/2609.19439v5#page=30) and [Theorem 22.1](https://arxiv.org/pdf/2609.19439v5#page=40) assumes that \(F\) is totally real and allows a division-algebra target. Its application on pp. 66–67 uses additional globalization data. We do not use that converse to deduce an arbitrary-signature assertion.

## 2. Standard support and the exterior-cube pole

### Proposition 2.1 — Ellipticity and proper support

Let \(U\) be an irreducible determinant-one three-dimensional representation of a group \(\Gamma\), with \(U\not\simeq U^\vee\).

The image of \(jU\) lies in no proper parabolic subgroup of \(G_2(\mathbf C)\). Its standard realization lies in a Siegel Levi of \(\mathrm{SO}_7(\mathbf C)\).

**Proof.** The standard module
\[
V=\mathbf1\oplus U\oplus U^\vee
\]
has a unique invariant line. This line is nonisotropic because its multiplicity is one and the invariant symmetric form is nondegenerate. There is also no invariant two-dimensional subspace.

The two maximal parabolic types of \(G_2\) stabilize an isotropic line and a distinguished isotropic two-plane, respectively. Both possibilities are excluded.

The centralizer in \(G_2(\mathbf C)\) is \(\mu_3\). Indeed, the stabilizer of the invariant line is \(\mathrm{SL}_3\rtimes\mathbf Z/2\mathbf Z\), and nonselfduality excludes the outer component from the centralizer. Schur’s lemma gives the center of \(\mathrm{SL}_3\) in the identity component.

On the orthogonal side, \(U\) and \(U^\vee\) form complementary totally isotropic spaces. The associated Levi is \(\mathrm{GL}_3\) in \(\mathrm{SO}_7\). \(\square\)

### Proposition 2.2 — Exact exterior-cube pole

For the family (2), the partial exterior-cube \(L\)-function has a pole of order three at \(s=1\), and the ordinary standard \(L\)-function has a simple pole there.

**Proof.** Using \(\det U=1\), one obtains
\[
\begin{aligned}
\bigwedge^3V
\simeq{}&
2\cdot\mathbf1
\oplus U\oplus U^\vee
\oplus(U\otimes U^\vee)\\
&\oplus(U\otimes U)
\oplus(U^\vee\otimes U^\vee).
\end{aligned}
\tag{9}
\]
The dimensions sum to \(2+6+27=35\).

For a sufficiently large finite set of places \(S\),
\[
\begin{aligned}
L^S(s,\Lambda,\wedge^3)
={}&\zeta_F^S(s)^2
L^S(s,\tau)L^S(s,\tau^\vee)\\
&\cdot L^S(s,\tau\times\tau^\vee)
L^S(s,\tau\times\tau)
L^S(s,\tau^\vee\times\tau^\vee).
\end{aligned}
\tag{10}
\]

The two zeta factors and the mixed Rankin–Selberg factor give three simple poles. The other factors are holomorphic and nonzero at \(1\) by nonselfduality and Rankin–Selberg nonvanishing, as in [Brumley, Theorem 5](https://arxiv.org/pdf/math/0306052#page=2). The strict local exponent bounds ensure that omitting finitely many local factors does not alter the order.

The standard factorization is
\[
L^S(s,\Lambda)=
\zeta_F^S(s)L^S(s,\tau)L^S(s,\tau^\vee).
\]
Its pole is simple. \(\square\)

For comparison, the same exterior-cube calculation gives order five when \(\tau\simeq\tau^\vee\). We retain the nonselfdual hypothesis in the results below.

The pole calculation is independent of the proof of cuspidality in Theorem 1.

## 3. A conditional comparison for the entire generic weak family

The direct theta construction identifies actual generic projections. We now consider an arbitrary globally generic cuspidal representation of \(G(\mathbf A_F)\) with weak standard transfer (2).

### 3.1. Additional hypotheses

We use the following two inputs in the precise form of the companion manuscript [*Conditional standard reciprocity for split \(G_2\) over number fields*, §§1.2 and 3–5](https://github.com/jawest/langlands-atg/blob/134c6f6945e125e5ffb2c0e4ecc1cc73c57ef07b/research/reductive-reciprocity/split-g2-all-places.md#L41-L49).

**(K) Global minimal kernel and center comparison.** The split adjoint \(E_7\) minimal representation admits the global realization of [Savin, Appendix A.3–A.9](https://arxiv.org/pdf/1909.05933#page=24), with the stated local minimal representations, continuous rank-one Fourier functionals, equivariance and uniform moderate growth. We use the global Whittaker nonvanishing calculation and the archimedean kernel differentiation and center-transfer lemmas of the companion manuscript. These include both complexified Lie-algebra factors at a complex place.

**(A) Symplectic classification.** Arthur’s classification for split symplectic groups is available with its discrete global parameters, standard unramified transfer, local packet construction and localization, including the extended local parameters required without finite-place Ramanujan. The relevant statements are Arthur’s Theorems 1.5.1–1.5.2 and 2.2.1.

For archimedean localization we use the singular integral real and simultaneous complex Weyl-orbit lemmas of the [companion manuscript, §7](https://github.com/jawest/langlands-atg/blob/134c6f6945e125e5ffb2c0e4ecc1cc73c57ef07b/research/reductive-reciprocity/split-g2-all-places.md#L621-L826). Their applicable hypotheses and the additional origin comparison are specified below.

### Theorem 2 — Conditional localization and generic uniqueness

Assume **(K)** and **(A)**. Let \(\sigma\) be a globally generic cuspidal representation of split \(G_2(\mathbf A_F)\) with weak standard transfer \(\Lambda\).

Then (3) holds at every finite place.

Suppose additionally that the normalized archimedean infinitesimal-character entries of \(\tau\) are integral, including the entries of both factors at a complex place. Then
\[
r_7\circ\phi_{\sigma_v}
\simeq
\mathbf1\oplus\phi_{\tau_v}\oplus\phi_{\tau_v}^\vee
\qquad\text{at every place }v.
\tag{11}
\]

Under these hypotheses the weak standard family (2) determines at most one globally generic cuspidal isomorphism class. Together with the forward global input of Theorem 1, it determines exactly one.

The conclusion concerns isomorphism classes. It makes no assertion about global multiplicity or the complete automorphic packet.

## 4. The surviving Siegel constant term

### 4.1. Excluding discrete symplectic support

Put
\[
H_6=\mathrm{PGSp}_6,\qquad S_6=\mathrm{Sp}_6.
\]
Let \(\Omega_7\) be the global minimal representation in **(K)**.

For \(f\in\Omega_7\) and \(h\in\sigma^\vee\), consider
\[
u_{f,h}(g)=
\int_{G(F)\backslash G(\mathbf A_F)}
\theta(f)(x,g)h(x)\,dx .
\tag{12}
\]
Rapid decay and moderate growth give absolute convergence.

[Savin, Theorem A.9](https://arxiv.org/pdf/1909.05933#page=28), with the rational unfolding and good-place normalization of the [companion manuscript, Proposition 3.1](https://github.com/jawest/langlands-atg/blob/134c6f6945e125e5ffb2c0e4ecc1cc73c57ef07b/research/reductive-reciprocity/split-g2-all-places.md#L169-L255), gives data with a nonzero Whittaker coefficient at the identity. The Whittaker unipotent lifts to \(S_6\), so the pullback of (12) to \(S_6\) is nonzero.

Take compact-finite data spherical outside a finite set. By [Savin–Woodbury, Theorem 1.1 and §4.2.3](https://arxiv.org/pdf/1301.4542#page=12), the good-place parameter on \(H_6\) is obtained from the inclusion \(G_2(\mathbf C)\hookrightarrow\mathrm{Spin}_7(\mathbf C)\). Pullback to \(S_6\) projects it to \(\mathrm{SO}_7(\mathbf C)\). Its standard family is (2).

Suppose the pulled-back form were cuspidal. A nonzero irreducible cuspidal projection would have a discrete global symplectic parameter. The associated standard support would be
\[
\boxplus_i\ \boxplus_{k=0}^{d_i-1}
\rho_i|\det|^{(d_i-1)/2-k},
\tag{13}
\]
where the \(\rho_i\) are unitary selfdual cuspidal representations.

[Jacquet–Shalika, Theorem 4.4](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=34) and the unitarity of the three constituents of \(\Lambda\) force every \(d_i=1\). Discreteness then requires distinct individually selfdual constituents. The pair \(\tau,\tau^\vee\) contradicts this requirement.

Thus a nonzero proper constant term must occur.

### 4.2. Minimal support and uniform exponent extraction

Choose a proper standard parabolic \(P=MN\) minimal under inclusion among those with nonzero raw constant term
\[
\Phi(g)=\int_{N(F)\backslash N(\mathbf A_F)}
u_{f,h}(ng)\,dn .
\tag{14}
\]
Transitivity of constant terms makes \(\Phi\) cuspidal along \(M\).

Let \(A_P\) be the real split component of the center of \(M\). Its twisted action on the raw constant term is
\[
(a\cdot\Phi)(g)=\delta_P(a)^{-1/2}\Phi(ag).
\tag{15}
\]
Use the generalized-exponent decomposition of [Bernstein–Lapid, §6.2, equations (6.2)–(6.6)](https://arxiv.org/pdf/1911.02342#page=16).

For any nonzero generalized-exponent component one can apply a maximal nonvanishing product of twisted differences to obtain a genuine eigenvector \(\Phi'\). These operations commute with right translation and preserve all good-place Hecke eigenvalues.

Choose a compact \(k\) for which
\[
C_k(m)=\delta_P(m)^{-1/2}\Phi'(mk)
\tag{16}
\]
is nonzero. At a good place the normalized relative Satake transformation is
\[
\mathcal S_M T(m)=
\delta_P(m)^{1/2}\int_{N(F_v)}T(mn)\,dn.
\tag{17}
\]
This follows from [Savin–Woodbury, equation (8) and Lemma 2.2](https://arxiv.org/pdf/1301.4542#page=4), which apply to arbitrary smooth coefficient modules.

After removing the split-center character, project onto a nonzero irreducible cuspidal summand on \(M(\mathbf A_F)^1\), then restore the character. This retains the good-place Hecke eigenvalues.

Writing
\[
M\simeq\prod_i\mathrm{GL}_{d_i}\times\mathrm{Sp}_{2m},
\qquad \sum_i d_i+m=3,
\]
the extracted standard support is
\[
\Pi_0\boxplus
\bigboxplus_i(\rho_i\boxplus\rho_i^\vee).
\tag{18}
\]
Here \(\Pi_0\) is a weak standard transfer of the smaller symplectic constituent, supplied by [Cai–Friedberg–Kaplan, Theorem 0.1](https://arxiv.org/pdf/1802.02637#page=2). For \(m=0\) put \(\Pi_0=\mathbf1\).

Jacquet–Shalika uniqueness, including the norm twists in [§4.2](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=31), identifies (18) with (2). The single trivial constituent cannot supply a contragredient pair. The only available pair is \(\tau,\tau^\vee\).

We have proved
\[
\boxed{
M=\mathrm{GL}_3,\qquad
\rho=\tau\ \text{or}\ \tau^\vee,\qquad
\text{normalized split exponent }0.
}
\tag{19}
\]

In particular, every minimal nonzero proper constant term is Siegel. The same argument applies after arbitrary variation of the data at one specified place, because the remaining good places still determine the support. All constant terms for parabolics strictly contained in the Siegel parabolic vanish on this space of variations.

It remains to extract a genuine exponent uniformly on the variation space.

#### The common annihilator

Fix the place to be varied and fix the other local factors. Let \(\mathcal W\) be the span of the raw Siegel constant terms obtained in this manner. Any initial right translation needed to choose nonzero data is absorbed into the kernel vector before varying the local slot.

Write \(f_0=[F:\mathbf Q]\). For the Siegel parabolic,
\[
\delta_P(m)=|\det m|_{\mathbf A_F}^{4}.
\]
Let \(a(t)\) have component \(e^tI_3\) at each archimedean place and identity elsewhere. The twisted split-center differential is
\[
D\Phi(g)=
\left.\frac{d}{dt}\right|_{t=0}\Phi(a(t)g)
-6f_0\,\Phi(g).
\tag{20}
\]

For a raw constant term define \(C_k(m)=\delta_P(m)^{-1/2}\Phi(mk)\). On these normalized functions \(D\) becomes the ordinary scalar Lie generator.

The fixed archimedean \(S_6\)-central character supplied by **(K)** acts on every \(C_k\) through the normalized parabolic Harish–Chandra homomorphism. Indeed, place the unipotent factors on the left in the enveloping-algebra projection. A non-Levi monomial of zero split weight contains a positive unipotent factor, whose derivative vanishes on the left-\(N\)-invariant constant term. Conjugation by the half-modulus gives the normalized projection.

In each absolute factor the Weyl groups are
\[
W_{S_6}=(\{\pm1\}^3)\rtimes S_3,\qquad W_M=S_3.
\]
The scalar generator on \(M\) corresponds to \(x_1+x_2+x_3\). An annihilating polynomial before specialization is
\[
\prod_{\epsilon\in\{\pm1\}^3}
\left(X-\sum_{i=1}^3\epsilon_i x_i\right).
\]

For the global differential (20), take the polynomial
\[
\mathcal P(X)=
\prod_{\epsilon\in\{\pm1\}^{3f_0}}
\left(
X-\sum_{\iota:F\hookrightarrow\mathbf C}
\sum_{i=1}^3\epsilon_{\iota,i}x_{\iota,i}
\right).
\tag{21}
\]
The index \(\iota\) includes both absolute factors at each complex place. The signs are independent in all factors.

The coefficients are invariant under the product of the absolute symplectic Weyl groups. Specialization at the common infinitesimal character consequently gives a single polynomial of degree \(8^{f_0}\) annihilating \(D\) on \(\mathcal W\).

Every nonzero generalized-exponent component could be reduced to a genuine eigenvector and subjected to the preceding support calculation. Equation (19) forces each exponent to vanish. Repeated roots in (21) cause no difficulty. We obtain the uniform bound
\[
D^{\,8^{[F:\mathbf Q]}}\Phi=0
\qquad(\Phi\in\mathcal W).
\tag{22}
\]

Choose the largest \(d\geq0\) for which \(D^d\mathcal W\ne0\). Then
\[
D(D^d\mathcal W)=0.
\]
The entire image consists of genuine exponent-zero forms.

The operator \(D^d\) commutes with right translation and with the exceptional-group pairing. Its image need not lie in the original theta space. The construction requires only its equivariance and its nonzero image.

### 4.3. Constructing the local intertwiner

Put \(\Phi'=D^d\Phi\) and use the normalized functions
\[
C_x(m)=\delta_P(m)^{-1/2}\Phi'(mx).
\]
For \(m_0\in M(\mathbf A_F)\) and \(n_0\in N(\mathbf A_F)\),
\[
C_{m_0n_0x}
=\delta_P(m_0)^{1/2}R_M(m_0)C_x.
\tag{23}
\]

The exponent-zero condition puts these cuspidal Levi functions in the Hilbert space modulo the split center. Choose an orthogonal projection onto a global cuspidal summand \(\rho\) which retains a nonzero coefficient. Equation (19) gives \(\rho\simeq\tau\) or \(\tau^\vee\).

At a finite place, projection commutes with the smooth Levi action. After contracting the away-from-\(v\) factors against a suitable vector, (23) gives a nonzero equivariant map
\[
\Theta_{7,v}(\sigma_v)|_{S_6(F_v)}
\longrightarrow
I_P^{S_6(F_v)}(\rho_v).
\tag{24}
\]

Here \(\Theta_{7,v}\) denotes the big local exceptional theta lift to \(\mathrm{PGSp}_6(F_v)\). The map factors through this lift because the original pairing is invariant under the diagonal action of \(G(F_v)\).

#### Archimedean compact picture

At \(v\mid\infty\), work with Harish–Chandra modules. Let \(K_E,K_G,K_S\) be compatible maximal compact subgroups.

For fixed compact-finite \(\Phi'\), the range of
\[
k\longmapsto C_k,\qquad k\in K_S,
\]
spans a finite-dimensional space because the right compact orbit of \(\Phi'\) does. Each \(C_k\) is finite under the Levi center by the finite invariant-ring inclusion
\[
\mathbf C[\mathfrak h^*]^{W_{S_6}}
\subset
\mathbf C[\mathfrak h^*]^{W_M}.
\]
Cuspidal rapid decrease, including derivatives, makes it a smooth Hilbert vector modulo the split center.

The orthogonal Levi projection commutes with the Levi action and its differentiated action on these smooth vectors. To see the full symplectic equivariance, choose a local Iwasawa decomposition
\[
k\exp(tX)=m(t)n(t)k(t),\qquad m(0)=n(0)=1.
\]
Equation (23) becomes
\[
C_{k\exp(tX)}
=
\delta_P(m(t))^{1/2}R_M(m(t))C_{k(t)}.
\tag{25}
\]
Differentiating at zero gives the sum of the half-modulus derivative, the derived Levi action and the compact-picture derivative. The projection commutes with each term.

Choose the projection and the continuous partial inner product in the away-place factors after fixing a surviving nonzero coefficient. Contraction preserves equivariance. The differentiation and compact-averaging properties in **(K)** yield a nonzero map
\[
T_v:
\Omega_{7,v}^{K_E\text{-fin}}
\otimes(\sigma_v^\vee)^{K_G\text{-fin}}
\longrightarrow
I_P^{S_6(F_v)}(\rho_v)^{K_S\text{-fin}}.
\tag{26}
\]
It is \((\mathfrak g_2,K_G)\)-invariant and \((\mathfrak{sp}_6,K_S)\)-equivariant.

This constructs the archimedean intertwiner directly on compact-finite vectors. The modulus in (23)–(25) is the normalized induction modulus already accounted for in (15)–(17).

## 5. Finite localization from the Siegel term

### 5.1. Constituents of the normalized Siegel induction

Fix a finite place \(v\). Put
\[
R=\phi_{\rho_v},\qquad
R_7=\mathbf1\oplus R\oplus R^\vee.
\]

We claim that every irreducible composition factor of \(I_P^{S_6(F_v)}(\rho_v)\) has ordinary standard parameter \(R_7\).

If \(\rho_v\) is tempered, this follows immediately from [Atobe, Theorem 3.1(4)](https://arxiv.org/pdf/1812.06607#page=9), applied with the residual group \(\mathrm{Sp}_0\).

Suppose that \(\rho_v\) is nontempered. The unitary generic \(\mathrm{GL}_3\) classification gives
\[
\rho_v=
\chi\nu^s\times\chi^{-2}\times\chi\nu^{-s},
\qquad 0<s<\frac12,
\tag{27}
\]
where \(\nu=|\cdot|_v\) and \(\chi\) is unitary. The two outer factors form a complementary-series pair. The central character determines the middle factor.

By induction in stages and Weyl invariance of normalized parabolic induction in the Grothendieck group, the Siegel induction has the same composition factors as
\[
(\chi\nu^s\times\chi^{-1}\nu^s)
\rtimes(\chi^{-2}\rtimes\mathbf1).
\tag{28}
\]

The inner rank-one induction is tempered and may split. By Atobe’s Theorem 3.1(4), every one of its constituents has standard parameter
\[
R_0=\mathbf1\oplus\chi^{-2}\oplus\chi^2.
\]
The ensuing standard modules have positive inducing parameter
\[
R_+=(\chi\oplus\chi^{-1})\nu^s
\]
and full standard parameter
\[
R_+\oplus R_0\oplus R_+^\vee=R_7.
\]

Let \(\phi\) be the associated ordinary \(\mathrm{SO}_7(\mathbf C)\)-valued parameter. We have
\[
\operatorname{Ad}\phi\simeq\wedge^2 R_7.
\]
All real shifts in its local Artin factor are at least \(-2s>-1\). Thus \(L(s',\operatorname{Ad}\phi)\) is regular at \(s'=1\).

[Gan–Ichino, Proposition B.1](https://arxiv.org/pdf/1409.6824#page=58) gives genericity of this packet. [Atobe, Theorems 3.1(5) and 3.2](https://arxiv.org/pdf/1812.06607#page=10), equivalently [Heiermann, Theorem 3.2](https://arxiv.org/pdf/1504.04524#page=10), imply that every associated standard module is irreducible.

Consequently all composition factors in (28), and hence in the original Siegel induction, have ordinary parameter \(\phi\).

This proves the claim, including the case of a reducible inner tempered induction.

### 5.2. Passing to the small exceptional lift

From (24), take an irreducible quotient \(\pi_v\) of its nonzero image. It is a composition factor of the normalized Siegel induction and therefore has standard parameter \(R_7\).

Put
\[
H_v=\mathrm{PGSp}_6(F_v),\qquad
S'_v=\operatorname{im}\bigl(\mathrm{Sp}_6(F_v)\to H_v\bigr).
\]
The group \(S'_v\) is open and normal of finite index, with quotient \(F_v^\times/F_v^{\times2}\). Since \(\pi_v\) is a quotient of the restricted theta space, it factors through \(S'_v\).

Finite-index Frobenius reciprocity gives a nonzero map
\[
\Theta_{7,v}(\sigma_v)
\longrightarrow
\operatorname{Ind}_{S'_v}^{H_v}\pi_v.
\tag{29}
\]
Restriction of the target to \(S'_v\) is a finite direct sum of conjugates of \(\pi_v\).

Choose a simple quotient of the image of (29). By [Gan–Savin, local Howe duality, Theorem 1.2](https://arxiv.org/pdf/2102.00372#page=2), it is the small theta lift \(\theta_{7,v}(\sigma_v)\). Its restriction to \(S'_v\) has constituents in the conjugacy orbit of \(\pi_v\).

We have therefore identified the parameter of an actual restriction constituent of the small lift. [Gan–Savin, LLC Main Theorem (iv)(b)](https://arxiv.org/pdf/2209.07346#page=2) gives
\[
r_7\circ\phi_{\sigma_v}
\simeq R_7
\simeq\mathbf1\oplus\phi_{\tau_v}\oplus\phi_{\tau_v}^\vee.
\]

The injectivity in [Gan–Savin, Lemma 2.4(iii)](https://arxiv.org/pdf/2209.07346#page=9) identifies the \(G_2\)-valued parameter up to simultaneous conjugacy. This supplies the entire Weil–Deligne comparison, including monodromy.

The generic uniqueness statements of §§3.4–3.5 of the same source apply. This proves the finite-place assertion of Theorem 2.

## 6. Integral archimedean localization

Assume the additional integrality hypothesis of Theorem 2.

The archimedean components of \(\tau\) are tempered. Indeed, their real inducing exponents have absolute value strictly less than \(1/2\) by [Müller–Speh, Proposition 3.3](https://arxiv.org/pdf/math/0211030#page=17). Integral infinitesimal-character entries put those exponents in \(\frac12\mathbf Z\), so they vanish.

The normalized induction in (26) has infinitesimal character determined by \(R_7\). The kernel center identity in **(K)** is
\[
T(x,y)=(x+2y,x+y,y).
\tag{30}
\]
See [Loke–Savin, equation (5)](https://arxiv.org/pdf/1705.07145#page=8), [Harris–Khare–Thorne, Theorem 1.5](https://arxiv.org/pdf/1909.05933#page=7) and the [companion manuscript, Lemmas 4.1–4.3](https://github.com/jawest/langlands-atg/blob/134c6f6945e125e5ffb2c0e4ecc1cc73c57ef07b/research/reductive-reciprocity/split-g2-all-places.md#L257-L363).

The formula includes the Harish–Chandra shifts. Its inverse on the image is integral. At a complex place it applies separately to both complexified factors.

### 6.1. Real places

Write
\[
D_j=\operatorname{Ind}_{W_{\mathbf C}}^{W_{\mathbf R}}
(z/|z|)^j,\qquad j>0,\qquad
\epsilon=\operatorname{sgn}.
\]
Since \(\det D_j=\epsilon^{j+1}\), boundedness, integrality and determinant one leave exactly the following possibilities.

| \(\phi_{\tau_v}\) | Standard infinitesimal weights | Expected \(r_7\phi_{\sigma_v}\) |
|---|---|---|
| \(D_{2a}\oplus\epsilon,\ a>0\) | \(0,0,0,\pm a,\pm a\) | \(2D_{2a}\oplus\mathbf1\oplus2\epsilon\) |
| \(\mathbf1^3\) | \(0^7\) | \(\mathbf1^7\) |
| \(\mathbf1\oplus2\epsilon\) | \(0^7\) | \(\mathbf1^3\oplus4\epsilon\) |

All three rows have singular infinitesimal character.

By the [real exponent exclusion in the companion manuscript, Lemma 7.1](https://github.com/jawest/langlands-atg/blob/134c6f6945e125e5ffb2c0e4ecc1cc73c57ef07b/research/reductive-reciprocity/split-g2-all-places.md#L634-L706), a generic unitary real \(G_2\)-representation with this singular integral infinitesimal character is tempered.

For the first row, integrality implies \(\phi_{\sigma_v}(-1)=1\). Thus the image of the usual \(j_{\mathbf R}\in W_{\mathbf R}\) is an involution.

Every nonidentity involution in \(G_2(\mathbf C)\) has four negative eigenvalues in the standard representation. This follows from the representative \(\operatorname{diag}(-1,-1,1)\) in the long-root subgroup and (1).

The two copies of \(D_{2a}\) already contribute two negative eigenvalues. The remaining three-dimensional summand must therefore contain two sign characters. This proves
\[
r_7\phi_{\sigma_v}
\simeq2D_{2a}\oplus\mathbf1\oplus2\epsilon.
\tag{31}
\]

#### The origin

At the zero infinitesimal character, the same involution calculation leaves two possibilities on the exceptional side,
\[
\mathbf1^7,\qquad
\mathbf1^3\oplus4\epsilon.
\tag{32}
\]

The distinction is sphericality. The trivial toral parameter gives the spherical representation. The nontrivial sign datum has no compact-fixed vectors.

We determine the correct row using the actual map (26).

If \(\phi_{\tau_v}=\mathbf1^3\), the normalized Siegel induction is, by induction in stages, the normalized spherical principal series of \(\mathrm{Sp}_6(\mathbf R)\) induced from the trivial toral character at exponent zero. This principal series is irreducible by Kostant’s criterion, recorded in [Barbasch, p. 21, Lemma (2)](https://pi.math.cornell.edu/~barbasch/nsph.pdf#page=21).

If \(\phi_{\tau_v}=\mathbf1\oplus2\epsilon\), the corresponding normalized toral signs are \((1,\epsilon,\epsilon)\). Compact Frobenius reciprocity gives no \(K_S\)-fixed vectors in this induced space.

Let \(v_0\) be the common spherical vector of the split real \(E_7\) minimal representation. [Loke–Savin, Propositions 4.3 and 4.7](https://arxiv.org/pdf/1705.07145#page=8) give
\[
\Omega_{7,v}^{K_G}=U(\mathfrak{sp}_6)v_0,
\qquad
\Omega_{7,v}^{K_S}=U(\mathfrak g_2)v_0
\tag{33}
\]
on the compact-finite module.

If \(\sigma_v\) is spherical, take a nonzero \(K_G\)-fixed vector in \(\sigma_v^\vee\). It is cyclic. Invariance of \(T_v\) and averaging over \(K_G\) therefore give a nonzero pairing on \(\Omega_{7,v}^{K_G}\). The first identity in (33) implies that the image of the common spherical generator is nonzero for some such pairing. The target has a \(K_S\)-fixed vector.

Conversely, if the image of \(T_v\) contains a \(K_S\)-fixed vector, compact averaging gives a nonzero pairing on \(\Omega_{7,v}^{K_S}\). The second identity in (33) and \(\mathfrak g_2\)-invariance move the derived operators to the \(\sigma_v^\vee\) factor. A nonzero pairing with \(v_0\) remains. Averaging over \(K_G\) then forces \(\sigma_v\) to be spherical.

For the trivial source signs the target is irreducible spherical, so the nonzero image contains a \(K_S\)-fixed vector. For the other signs the target admits no such vector. This proves both origin rows in the table.

Generic uniqueness for the resulting real tempered parameters follows from [Shelstad, *Tempered Endoscopy for Real Groups III*, §11](https://sites.rutgers.edu/diana-shelstad/wp-content/uploads/sites/189/2019/10/shelstadtempend3.pdf#page=42), with the unique Whittaker datum of split \(G_2\).

### 6.2. Complex places

Use the normalized convention
\[
\phi(z)=z^\lambda\bar z^\mu.
\]
The two center identities determine the separate Weyl orbits of \(\lambda\) and \(\mu\). Boundedness of the source parameter gives
\[
W\mu=-W\lambda.
\tag{34}
\]

To see the orbit determination, the weights of the standard representation have the form
\[
0,\ \pm b_1,\ \pm b_2,\ \pm b_3,
\qquad b_1+b_2+b_3=0.
\]
A signed unordered triple satisfying this relation determines the \(G_2\) Weyl orbit. Any subset of entries whose signs can be changed while preserving the sum has sum zero. Such a change introduces only permutations, zero entries or overall sign.

The remaining issue is simultaneous Weyl position.

For an integral pair \((\lambda,\mu)\), put
\[
p=\langle\lambda,\alpha^\vee\rangle,\qquad
q=\langle\mu,\alpha^\vee\rangle.
\]
The corresponding adjoint Artin factor is
\[
\Gamma_{\mathbf C}(s+\max(p,q)).
\tag{35}
\]
Indeed, the complex character \(z^p\bar z^q\) has radial exponent \((p+q)/2\) and angular contribution \(|p-q|/2\).

The [simultaneous-orbit lemma of the companion manuscript, Lemma 7.3](https://github.com/jawest/langlands-atg/blob/134c6f6945e125e5ffb2c0e4ecc1cc73c57ef07b/research/reductive-reciprocity/split-g2-all-places.md#L770-L826) applies. We recall its essential rank-one test.

Genericity makes the corresponding standard module irreducible. If (35) had a pole at \(1\), some root would have \(p,q<0\). Move its negative to a simple root using simultaneous Weyl action. The positive integral pair \(P=-p,Q=-q\) gives a normalized rank-one induction with a proper finite-dimensional quotient
\[
\operatorname{Sym}^{P-1}\mathbf C^2
\otimes
\overline{\operatorname{Sym}^{Q-1}\mathbf C^2},
\]
with the appropriate central twist on the full Levi. Exact induction contradicts irreducibility.

In these conventions the rank-one principal series \(I(1,1)\) has the trivial quotient, while \(I(1,-1)\) is tempered.

Applying the regularity conclusion to opposite roots gives
\[
\langle\lambda,\alpha^\vee\rangle
\langle\mu,\alpha^\vee\rangle\leq0
\qquad\text{for every root }\alpha.
\]
Make \(\lambda\) dominant and use its stabilizer to make \(\mu\) antidominant on the zero subsystem. The inequality makes \(\mu\) antidominant on all remaining simple coroots. Equation (34) now forces
\[
\mu=-\lambda.
\]

This proves simultaneous parameter matching, including repeated and zero weights. The classification and singleton property for the complex parameter are given in [Mœglin–Renard, §§2–3 and Corollary 3.3](https://arxiv.org/pdf/1604.07328#page=6).

### 6.3. Completion of Theorem 2

Section 5 gives the full finite standard parameters. Sections 6.1–6.2 identify the archimedean standard parameters in the stated integral range.

[Griess, Theorem 1](https://doi.org/10.1007/BF01884298) gives strong control of fusion for \(G_2(\mathbf C)\) in the standard representation. Applied to the entire parameter image, this identifies the corresponding exceptional parameters up to simultaneous conjugacy.

The finite generic uniqueness results and the archimedean generic uniqueness just established determine every local isomorphism class. The restricted tensor product consequently determines the global isomorphism class.

Theorem 1 supplies existence under its separate global theta input. This completes the proof of Theorem 2. \(\square\)

## 7. A degree-21 arithmetic family

We give a construction over \(\mathbf Q\) for which the required cuspidal \(\mathrm{GL}_3\) input follows from cyclic automorphic induction.

### 7.1. The Galois extension

Put
\[
K=\mathbf Q(\zeta_7),\qquad
E=K^+,\qquad
k=\mathbf Q(\sqrt{-7}).
\]
Let
\[
\alpha=\frac{1+\sqrt{-7}}2,\qquad
u=\frac{\alpha}{\bar\alpha},\qquad
M=K(t),\qquad t^7=u.
\]

Since
\[
N_{k/\mathbf Q}(\alpha)=2,\qquad
\alpha+\bar\alpha=1,
\]
the ideals generated by \(\alpha\) and \(\bar\alpha\) are coprime. The extension \(K/\mathbf Q\) is unramified at \(2\), so the valuations of \(u\) above \(2\) are \(\pm1\). In particular \(M/K\) has degree seven.

Define
\[
\begin{aligned}
a|_K&=1,& a(t)&=\zeta_7t,\\
b(\zeta_7)&=\zeta_7^2,& b(t)&=t,\\
c(\zeta_7)&=\zeta_7^{-1},& c(t)&=t^{-1}.
\end{aligned}
\]
The element \(b\) fixes \(k\), while \(c(u)=u^{-1}\). These are automorphisms of \(M\), satisfying
\[
bab^{-1}=a^2,\qquad
[a,c]=[b,c]=1.
\]
The element \(c\) is complex conjugation. Hence
\[
L=M^{\langle c\rangle}
\]
is a totally real Galois extension of \(\mathbf Q\), with
\[
\operatorname{Gal}(L/\mathbf Q)
\simeq C_7\rtimes C_3,\qquad
\operatorname{Gal}(L/E)=\langle a\rangle.
\tag{36}
\]

The extension ramifies precisely at \(2\) and \(7\). Away from these primes the Kummer element is a unit and the exponent seven is invertible. At \(2\) the valuation calculation gives ramification of order seven. At \(7\), the cubic extension \(E/\mathbf Q\) already ramifies.

There is also a direct check of nontriviality of the Kummer extension at \(7\). With \(v_K(7)=6\),
\[
v_K(u-1)=3.
\]
Any unit \(w\) satisfying \(w^7\equiv1\pmod{\mathfrak p_K}\) has \(w\equiv1\pmod{\mathfrak p_K}\), and hence \(v_K(w^7-1)\geq7\). Thus \(u\) is not a seventh power locally.

### 7.2. The three-dimensional representation

Fix the character
\[
\chi:\operatorname{Gal}(L/E)\longrightarrow\mathbf C^\times,
\qquad \chi(a)=\zeta_7.
\]
Inflate it to \(\Gamma_E\) and put
\[
U=\operatorname{Ind}_{\Gamma_E}^{\Gamma_{\mathbf Q}}\chi.
\tag{37}
\]

The three exponents on \(C_7\) are \(1,2,4\). Their orbit has size three, so \(U\) is irreducible. Their sum is zero modulo seven, and \(b\) acts by a three-cycle. Consequently
\[
\det U=1.
\]
The dual orbit is \(3,5,6\), disjoint from the original orbit. Hence \(U\not\simeq U^\vee\).

For any other faithful choice \(\chi(a)=\zeta_7^r\), the orbit becomes \(r\{1,2,4\}\) modulo seven and the same conclusions hold.

The parameter
\[
jU:\Gamma_{\mathbf Q}\longrightarrow G_2(\mathbf C)
\]
is contained in no proper \(G_2\)-parabolic by Proposition 2.1.

Since \(U\) has finite image, the corresponding \(\ell\)-adic representations, after fixing coefficient-field embeddings, are geometric of weight zero with all Hodge–Tate weights zero. Their standard seven-dimensional realization is reducible as in (1).

### 7.3. Automorphic induction and exceptional descent

Let \(\widetilde\chi\) denote the finite-order Hecke character corresponding to \(\chi\), with reciprocity normalized compatibly with local Langlands. Put
\[
\tau=\operatorname{AI}_{E/\mathbf Q}(\widetilde\chi).
\]

The free cubic orbit gives cuspidality by [Henniart, Theorem 3](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=6) and [§§2.5–2.7](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=12). The finite local comparison follows from [Theorem 5, §1.12](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=8) and [§3.3](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=15), including places where the cubic algebra decomposes.

Therefore
\[
\phi_{\tau_p}\simeq U|_{W_{\mathbf Q_p}}
\]
at every finite prime. The central character is trivial, and the disjoint dual orbit makes \(\tau\) nonselfdual.

At infinity, \(E\otimes_{\mathbf Q}\mathbf R=\mathbf R^3\), and \(L\) is totally real. Henniart’s Theorems 3 and 4 give
\[
\phi_{\tau_\infty}=\mathbf1^3.
\]

Theorem 1 now gives a globally generic cuspidal \(\sigma\) of split \(G_2(\mathbf A_{\mathbf Q})\) satisfying
\[
\phi_{\sigma_p}\sim j\circ U|_{W_{\mathbf Q_p}}
\]
at every finite prime. In particular,
\[
r_7\phi_{\sigma_p}
\simeq
\mathbf1\oplus U|_{W_{\mathbf Q_p}}
\oplus U^\vee|_{W_{\mathbf Q_p}}.
\tag{38}
\]
All monodromy operators vanish.

Under the additional hypotheses of Theorem 2, the real exceptional representation is spherical with trivial real parameter, and the globally generic isomorphism class is unique.

### 7.4. Local and exterior-cube checks

At \(3\) the extension is unramified. The residue class of \(3\) has order three modulo \(\{\pm1\}\) in \((\mathbf Z/7)^\times\). Frobenius therefore projects to a generator of the cubic quotient. Its seven standard eigenvalues are
\[
1,1,1,\omega,\omega,\omega^2,\omega^2,
\qquad \omega^3=1,\quad\omega\ne1.
\]

At \(2\), the order-seven inertia acts nontrivially, with standard eigenvalues given by all seventh roots of unity.

Let \(\eta\) be a faithful character of the cubic quotient. A character calculation gives
\[
\operatorname{Sym}^2 U=U\oplus U^\vee,
\qquad
\operatorname{Ad}U=\eta\oplus\eta^2\oplus U\oplus U^\vee.
\]
Substitution into (9) yields
\[
\bigwedge^3(\mathbf1\oplus U\oplus U^\vee)
=
3\cdot\mathbf1\oplus\eta\oplus\eta^2
\oplus5(U\oplus U^\vee).
\tag{39}
\]

The exterior-cube character has values \(35,0,2\) on elements of orders \(1,7,3\), respectively, giving an independent verification of (39).

The three invariant lines recover the pole order three in Proposition 2.2 by automorphic induction and nonvanishing of the nontrivial Hecke factors.

### 7.5. Infinitely many examples

The field \(k=\mathbf Q(\sqrt{-7})\) has class number one. For each rational prime \(q\ne7\) split in \(k\), choose a generator \(\alpha_q\) of one of the two prime ideals above \(q\). Replace \(u\) by
\[
u_q=\frac{\alpha_q}{\overline{\alpha_q}}.
\]
The valuations above \(q\) are again \(\pm1\), and the preceding Kummer and group calculations apply.

The resulting extensions ramify at their respective primes \(q\) and are unramified outside \(\{q,7\}\). Distinct choices of \(q\) therefore give distinct ramification sets and distinct standard parameters. This yields infinitely many globally generic cuspidal exceptional lifts with the finite comparison (38).

## 8. Verification record and scope

| Assertion | Input or verification |
|---|---|
| Long-root embedding and duality | Gan–Savin Lemma 2.4 and Savin–Woodbury §4.2.2 |
| Global generic cuspidal projection | Takanashi v5, Theorem 17.5 and §21.2 |
| Relative Whittaker sign | Equations (4)–(6), with \(\psi(-t)\) |
| Positive local extensions | Gan–Savin Theorem 8.5(iii) |
| Full finite parameter | Gan–Savin LLC §3.2 and equation (8) |
| Residue characteristic three | Generic uniqueness in Gan–Savin Proposition 3.2 |
| Exact exterior-cube pole | Equation (10) and Rankin–Selberg nonvanishing |
| Failure of discrete symplectic support | Arthur’s classification and equation (13) |
| Unique minimal proper support | Normalized Satake transport and Jacquet–Shalika uniqueness |
| Uniform exponent extraction | Equations (20)–(22), degree at most \(8^{[F:\mathbf Q]}\) |
| Local intertwiner | Equations (23)–(26), including the compact-picture differentiated action |
| Finite Siegel constituents | Atobe Theorems 3.1–3.2 and Gan–Ichino Proposition B.1 |
| Actual small theta quotient | Equation (29) and Gan–Savin Theorem 1.2 |
| Integral real origin | Normalized toral signs, Barbasch’s irreducibility criterion and Loke–Savin cyclicity |
| Complex simultaneous parameter | Opposite-root regularity and the simultaneous Weyl-orbit lemma |
| Degree-21 arithmetic realization | Equations (36)–(39) and cyclic automorphic induction |

**Theorem 1** establishes existence and exact finite comparison for the direct globally generic \(E_6\) projections, relative to its named global theta source. It requires no symplectic classification argument.

**Theorem 2** is a separate conditional result. Its arbitrary-signature finite comparison uses **(K)** and **(A)** and the equivariant Siegel extraction. Its all-place comparison and generic uniqueness additionally use the stated integral archimedean hypotheses and the companion manuscript’s local lemmas.

The arithmetic construction supplies an explicit infinite family of determinant-one, nonselfdual three-dimensional inputs. The associated exceptional parameters are elliptic in \(G_2\) while their standard realizations have proper Siegel support in \(\mathrm{SO}_7\).

The results are confined to the stated long-root \(A_2\) locus. They do not assert unrestricted exceptional reciprocity, complete packet parametrization, or global multiplicity one.

This is a mathematical proof under the stated inputs, not an end-to-end Lean formalization.
