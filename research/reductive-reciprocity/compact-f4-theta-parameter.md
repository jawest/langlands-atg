# A geometric Galois parameter for Shan's compact F₄ theta family

Let \(F_4^c/\mathbf Q\) be the group of type \(F_4\) compact over \(\mathbf R\) and split over every \(\mathbf Q_p\). Let \(f\) be a cuspidal Hecke eigenform of weight \(2n+12\), \(n\ge 0\), on \(\Gamma_0(N)\) with trivial character. [Shan, Theorem B and Corollary 6.2.3](https://arxiv.org/pdf/2501.19101v2#page=35) constructs a nonzero irreducible automorphic theta lift of the associated \(\mathrm{PGL}_2\) representation to \(F_4^c\). This note describes its good-prime parameters as those of a single geometric representation. Automorphic existence is Shan's theorem.

Use geometric Frobenius and write \(\epsilon\) for the cyclotomic character, so \(\epsilon(\mathrm{Frob}_p)=p^{-1}\). Take the geometric normalization of the usual modular Galois representation \(\rho_{f,\ell}\), with trace \(a_p(f)\) and determinant \(p^{2n+11}\) on geometric Frobenius at good primes (dualize the arithmetic-Frobenius version). Thus \(\det \rho_{f,\ell}=\epsilon^{-(2n+11)}\).

Write \(\iota:\mathrm{SL}_2\times\mathrm{SL}_2\to\widehat F_4\) for the principal embedding in the first \(\mathrm{Sp}_6\) factor followed by Shan's map \(\mathrm{Sp}_6\times\mathrm{SL}_2\to\widehat F_4\). The kernel is diagonal \(\mu_2\): the principal \(\mathrm{SL}_2\) acts on the six-dimensional standard representation as \(\operatorname{Sym}^5\), hence sends \(-I\) to \(-I\). See [Shan, §1.1](https://arxiv.org/pdf/2501.19101v2#page=2) and [Shan, §4.7.10](https://arxiv.org/pdf/2407.05859v2#page=52).

For \(B\in \mathrm{GL}_2\) define
\[
j(B)=\iota\bigl(\operatorname{diag}(z^{-1},z),zB\bigr),
\qquad z^2=(\det B)^{-1}.
\]
The two signs of \(z\) give the same result by the diagonal kernel. To see algebraicity, first define the displayed morphism on the algebraic double cover \(\{(B,z):z^2\det B=1\}\). It is a homomorphism under componentwise multiplication and trivial on the kernel of projection to \(\mathrm{GL}_2\), so descends to \(\mathrm{GL}_2\). Its kernel is trivial by the same diagonal-kernel calculation.

The promised representation is
\[
R_{f,\ell}=j\circ(\epsilon^{n+5}\rho_{f,\ell}).
\]
In fact \(\det(\epsilon^{n+5}\rho_{f,\ell})=\epsilon^{-1}\). At \(p\nmid N\ell\), choose \(z=p^{-1/2}\) under a coefficient identification. The two factors are then \(\operatorname{diag}(p^{1/2},p^{-1/2})\) and the normalized modular Satake parameter \(p^{-(2n+11)/2}\rho_{f,\ell}(\mathrm{Frob}_p)\). Their image is exactly Shan's good-prime class, by [§1.1 and Remark 3.2.4](https://arxiv.org/pdf/2501.19101v2#page=19).

The degree-26 restriction in [Shan, §4.7.10](https://arxiv.org/pdf/2407.05859v2#page=52) is
\[
(\operatorname{Sym}^8\oplus\operatorname{Sym}^4)\boxtimes 1
\ \oplus\ \operatorname{Sym}^5\boxtimes\mathrm{Std}.
\]
It gives
\[
V_{26}\circ R_{f,\ell}
\simeq
\bigoplus_{a=-4}^4\epsilon^a
\ \oplus\ 
\bigoplus_{a=-2}^2\epsilon^a
\ \oplus\
\bigoplus_{j=0}^5 \rho_{f,\ell}\epsilon^{n+3+j}.
\]
All twists are integral. Continuity follows from the algebraic map \(j\), and geometricity from that of the modular representation and closure under tensor operations. Equivalently \(V_{26}\) is faithful and the displayed representation is geometric. For example, for the weight-12 form \(\Delta\), \(a_2=-24\), and the good-prime trace for \(\ell\ne2\) is
\[
\sum_{a=-4}^4 2^{-a}+\sum_{a=-2}^2 2^{-a}-24\sum_{a=3}^8 2^{-a}
=\frac{1081}{32}.
\]

The standard representation here is reducible and its image is in a proper algebraic subgroup. This is a compact-at-infinity, good-prime family, not a split generic descent or a ramified parameter theorem. No end-to-end Lean claim is made.
