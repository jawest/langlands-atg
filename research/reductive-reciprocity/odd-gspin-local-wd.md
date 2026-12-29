# Finite-place defining parameters for split odd general spin groups

Let \(F\) be a number field, let \(G_n=\mathrm{GSpin}_{2n+1}\) be split, and let \(\pi\) be a globally generic unitary cuspidal automorphic representation of \(G_n(\mathbf A_F)\) with central character \(\chi\). Write \(\Pi\) for its Asgari–Shahidi transfer to \(\mathrm{GL}_{2n}(\mathbf A_F)\).

Use normalized parabolic induction, geometric Frobenius and the corresponding normalization of local Langlands. Write
\[
\mathrm{Std}:\mathrm{GSp}_{2n}(\mathbf C)
\hookrightarrow\mathrm{GL}_{2n}(\mathbf C)
\]
for the defining representation.

## Proposition

Assume the ramified local transfer description of Asgari–Shahidi, Proposition 5.1, equation (5.2), in the precise form recorded below.

For every finite place \(v\), the generic Langlands parameter constructed by Heiermann–Kim satisfies
\[
\boxed{
\mathrm{Std}\circ\phi_{\pi_v}
\simeq\operatorname{rec}_v(\Pi_v),
\qquad
\operatorname{sim}\phi_{\pi_v}=\chi_v.
}
\]

The first equality is an isomorphism of Frobenius-semisimple Weil–Deligne representations retaining monodromy. No square-root condition on \(\chi_v\) or restriction on the residual supercuspidal rank is required.

## 1. The actual transfer and the tempered core

Fix \(v\), put \(\nu=|\det|_v\), and write
\[
D_v(\tau)=\tau^\vee\otimes(\chi_v\circ\det).
\]

By the generic standard-module theorem, write
\[
\pi_v\simeq
\tau_1\nu^{b_1}\times\cdots\times\tau_r\nu^{b_r}
\rtimes\pi_0,
\]
where \(b_1>\cdots>b_r>0\), each \(\tau_j\) is tempered on \(\mathrm{GL}_{a_j}(F_v)\), and \(\pi_0\) is tempered generic on \(G_m(F_v)\), with
\[
m+\sum_j a_j=n.
\]

Here \(m\) is the rank of the tempered standard-module core. The residual supercuspidal rank used in a supercuspidal-support argument can be smaller.

For a representation \(X\) of \(\mathrm{GL}_{2m}(F_v)\), define
\[
\begin{aligned}
I(X)={}&
\tau_1\nu^{b_1}\times\cdots\times\tau_r\nu^{b_r}
\times X\\
&\times D_v(\tau_r)\nu^{-b_r}
\times\cdots\times D_v(\tau_1)\nu^{-b_1}.
\end{aligned}
\]

**Named input.** [Asgari–Shahidi, Proposition 5.1, equation (5.2), pp. 20–21](https://math.okstate.edu/people/asgari/Files/gspin21.pdf#page=20) gives the actual global transfer component as the irreducible full induction
\[
\Pi_v\simeq I(\Pi_0)
\]
for a tempered representation \(\Pi_0\) of \(\mathrm{GL}_{2m}(F_v)\). The first step of their proof also gives
\[
\gamma(s,\rho\times\pi_v,\psi_v)
=
\gamma(s,\rho\times\Pi_v,\psi_v)
\tag{1}
\]
for every supercuspidal general linear test \(\rho\).

**Source qualification.** The final proof paragraph of Proposition 5.1 applies the globally occurring tempered case to the isolated tempered core without separately establishing its global occurrence. The auxiliary-place labels \(v,w\) also change in the replacement argument. We therefore take the explicit assertion of equation (5.2) as a named input here.

[Kim, Proposition 4.7, Corollary 4.8 and Theorem 4.9](https://arxiv.org/pdf/1507.07156#page=11) construct a tempered generic lift \(Q_0\) of \(\pi_0\) and a local lift of \(\pi_v\) given initially by the Langlands quotient \(J(I(Q_0))\).

For each supercuspidal GL test \(\rho\), put
\[
E_\rho(s)=\prod_j
\gamma(s+b_j,\rho\times\tau_j,\psi_v)
\gamma(s-b_j,\rho\times D_v(\tau_j),\psi_v).
\]

Multiplicativity, equation (1), and the tempered lift identities give
\[
\begin{aligned}
E_\rho(s)\gamma(s,\rho\times\Pi_0,\psi_v)
&=\gamma(s,\rho\times\Pi_v,\psi_v)\\
&=\gamma(s,\rho\times\pi_v,\psi_v)\\
&=E_\rho(s)\gamma(s,\rho\times\pi_0,\psi_v)\\
&=E_\rho(s)\gamma(s,\rho\times Q_0,\psi_v).
\end{aligned}
\]

Cancel the common nonzero meromorphic factor \(E_\rho(s)\).

Both GL cores are tempered and hence generic. Equality of their rank-one twisted gamma factors implies equality of their central characters by [Jacquet–Liu, pp. 1–2, citing JNS Corollary 2.7](https://arxiv.org/pdf/1601.03656#page=2). The common character is \(\chi_v^m\), since the full transfer has central character \(\chi_v^n\) and each outer pair contributes \(\chi_v^{a_j}\).

[Henniart’s local converse theorem, as stated in Jiang–Soudry, Theorem 1.1](https://annals.math.princeton.edu/wp-content/uploads/annals-v157-n3-p02.pdf#page=2), now gives
\[
Q_0\simeq\Pi_0.
\]

Consequently,
\[
J(I(Q_0))\simeq I(\Pi_0)\simeq\Pi_v.
\tag{2}
\]

When \(m=0\), omit the middle GL representation and the core comparison. The residual \(\mathrm{GSpin}_1\) character still supplies the multiplier in the opposite blocks.

This identifies Kim’s local lift with the actual component without requiring genericity of the initial Langlands quotient in the converse-theorem step.

## 2. Equality of all essentially discrete-series test factors

By equation (2) and [Kim, Theorem 4.10](https://arxiv.org/pdf/1507.07156#page=13), for every irreducible admissible generic representation \(X\) of \(\mathrm{GL}_a(F_v)\), for every \(a\ge1\),
\[
L(s,X\times\Pi_v)=L(s,X\times\pi_v).
\]

[Heiermann–Kim, Theorem 4.11](https://arxiv.org/pdf/1312.6482#page=14) identifies the right-hand side with the Artin factor of their constructed parameter. See also [Kim, Theorem 5.5](https://arxiv.org/pdf/1507.07156#page=14).

Write
\[
S_d=\operatorname{Sym}^{d-1}(\mathbf C^2).
\]
For every irreducible Weil representation \(\rho\) and every integer \(d\ge1\), take the essentially discrete-series test
\[
X_{\rho,d}=\operatorname{rec}_v^{-1}
(\rho^\vee\boxtimes S_d).
\]

Putting \(A_{\rho,d}=\rho^\vee\boxtimes S_d\), the GL compatibility of Rankin–Selberg and Artin factors in [Henniart, Theorem 1.5(iii), p. 590](https://www.numdam.org/article/BSMF_2002__130_4_587_0.pdf#page=4) gives
\[
\begin{aligned}
L(s,\operatorname{rec}_v(\Pi_v)\otimes A_{\rho,d})
&=L(s,X_{\rho,d}\times\Pi_v)\\
&=L(s,X_{\rho,d}\times\pi_v)\\
&=L(s,\mathrm{Std}\phi_{\pi_v}\otimes A_{\rho,d}).
\end{aligned}
\tag{3}
\]

The full family of \(L\)-factor identities in (3) supplies the information needed to recover the Deligne block sizes.

## 3. Recovering monodromy

We include the inversion explicitly, following [Henniart, §§2.3–2.4](https://www.numdam.org/article/BSMF_2002__130_4_587_0.pdf#page=8) and [§4.2](https://www.numdam.org/article/BSMF_2002__130_4_587_0.pdf#page=13), with the special representations centered in unitary normalization.

Write a Frobenius-semisimple Weil–Deligne representation as
\[
D=\bigoplus_{\sigma,k}
m_{\sigma,k}\,\sigma\boxtimes S_k.
\]

For a fixed irreducible Weil representation \(\rho\), define
\[
L_d(s)=L(s,D\otimes(\rho^\vee\boxtimes S_d)),
\qquad L_0(s)=1.
\]

The Clebsch–Gordan decomposition
\[
S_k\otimes S_d
\simeq
\bigoplus_{j=0}^{\min(k,d)-1}S_{k+d-1-2j}
\]
shows that one block \(\sigma\boxtimes S_k\) contributes
\[
\prod_{j=0}^{\min(k,d)-1}
L\left(s+\frac{k+d-2}{2}-j,
\sigma\otimes\rho^\vee\right)
\]
to \(L_d(s)\).

The initial shifts agree with those in \(L_{d-1}(s+1/2)\). Every factor cancels when \(k<d\). When \(k\ge d\), precisely the final factor remains. Therefore
\[
B_d(s):=\frac{L_d(s)}{L_{d-1}(s+1/2)}
=
\prod_{\sigma,\,k\ge d}
L\left(s+\frac{k-d}{2},
\sigma\otimes\rho^\vee\right)^{m_{\sigma,k}}.
\]
A second cancellation yields
\[
\boxed{
\frac{B_d(s)}{B_{d+1}(s+1/2)}
=
\prod_\sigma
L(s,\sigma\otimes\rho^\vee)^{m_{\sigma,d}}.
}
\tag{4}
\]

The pole order of the right-hand side at \(s=0\) is exactly \(m_{\rho,d}\). Indeed, the Frobenius-fixed subspace of
\(\operatorname{Hom}_{I_v}(\rho,\sigma)\) is
\(\operatorname{Hom}_{W_{F_v}}(\rho,\sigma)\), whose dimension is zero or one by Schur’s lemma. Frobenius semisimplicity identifies that dimension with the pole multiplicity.

Thus the collection of factors in (3) determines every \(m_{\rho,d}\), including all Deligne block sizes.

### A six-dimensional control

Take
\[
D=S_2\oplus S_4,\qquad \rho=\mathbf1,
\qquad Z(s)=(1-q_v^{-s})^{-1}.
\]
The first quotients are
\[
\begin{aligned}
B_2(s)&=Z(s)Z(s+1),\\
B_3(s)&=Z(s+1/2),\\
B_4(s)&=Z(s),\\
B_5(s)&=1.
\end{aligned}
\]

The corresponding second quotients are
\[
\begin{aligned}
B_2(s)/B_3(s+1/2)&=Z(s),\\
B_3(s)/B_4(s+1/2)&=1,\\
B_4(s)/B_5(s+1/2)&=Z(s).
\end{aligned}
\]
Their pole orders recover
\[
m_{\mathbf1,2}=1,\qquad
m_{\mathbf1,3}=0,\qquad
m_{\mathbf1,4}=1.
\]
The recovered monodromy has Jordan blocks of sizes two and four.

## 4. Similitude and conclusion

Applying (4) to the two sides of (3) gives
\[
\mathrm{Std}\circ\phi_{\pi_v}
\simeq\operatorname{rec}_v(\Pi_v)
\]
as Frobenius-semisimple Weil–Deligne representations.

The similitude follows separately from the construction of the generic parameter. In the supercuspidal case, [Heiermann–Kim, Theorems 4.7–4.8](https://arxiv.org/pdf/1312.6482#page=12) supply the twisted alternating forms with common multiplier \(\chi_v\). The discrete-series construction in [Heiermann, §5.3](https://arxiv.org/pdf/math/0404177#page=22) adds a Deligne \(\mathrm{SL}_2\) with trivial similitude. The subsequent dual Levi embeddings pair each GL block \(A\) with \(\chi_v A^{-t}\), preserving that multiplier.

Consequently
\[
\operatorname{sim}\phi_{\pi_v}=\chi_v.
\]

This completes the finite automorphic comparison. Its proof uses neither generic injectivity on higher-rank supercuspidal representations nor a square root of the local central character. \(\square\)

This identifies two complex automorphic parameters. It does not identify a specific ramified arithmetic pairing with the automorphic one, and is not an end-to-end Lean proof.
