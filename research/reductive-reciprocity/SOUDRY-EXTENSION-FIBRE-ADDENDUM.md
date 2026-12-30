# The extension fibre of a regular CM Soudry member

Addendum to *Soudry and principal packets for split GSp₄*, §§4.3–4.6.

Let \(E/F\) be CM quadratic over a totally real field of degree \(d\), with involution \(c\) and quadratic character \(\xi\). Use geometric Frobenius and \(\mathrm{WD}(k(1))=\nu=|\cdot|\), over \(k=\overline{\mathbf Q}_\ell\), allowing a finite coefficient extension for each point. Let \(\theta\ne\theta^c\) be unitary with \(\theta|\cdot|_E^{-h/2}\) algebraic. Denote its arithmetic realization by \(\theta_\ell\), and that of \((\theta|_{C_F})|\cdot|_F^{-h}\) by \(\lambda_\ell\). Put
\[
 U=\operatorname{Ind}_{E/F}\theta_\ell,\quad
 \alpha=\theta_\ell/\theta_\ell^c,\quad
 \mu=\lambda_\ell(-1),\quad Q=U^\vee\otimes\mu\simeq U(-1).
\]
Assume the exponents of \(\theta/\theta^c\) in the convention \(z^n\bar z^{-n}\) are nonzero integers of common parity and \(E\not\subset F(\mu_{\ell^\infty})\).

Fix a nonempty finite set \(S\) of negative finite labels where the local inducing character is invariant under \(c\). Write \(a,b\) for its nonsplit and split counts and \(s=a+b\). Prescribe good spin classes of \(U\oplus Q\), the multiplier line \(\mu\), and the ordinary Frobenius-semisimplified WD classes at every finite place, including above \(\ell\). We fix no local intertwiner or filtered extension data.

**Proposition.** Put \(C^\circ=\{AC=B^2\}\setminus\{(0,0,0)\}\subset\mathbb A^3\). After linear coordinate choices the framed geometric symplectic classes form
\[
 X=\mathbb A^{d-1}\times(\mathbb G_m^2)^a\times(C^\circ)^b .
\]
Up to global equivariant isometry fixing the multiplier line, the classes are the points of the image of \(X\) under one common projectivization in its ambient vector space. This smooth irreducible rational variety has dimension \(d-2+2s\). The statement concerns coarse classes over \(k\).

### Extension coordinates

Chebotarev and Brauer–Nesbitt give semisimplification \(U\oplus Q\). The two simple factors have weights \(h,h+2\) and individually zero monodromy. Nonzero \(N\) forces nonsplitting and, by exactness and the WD weight relation, the direction \(Q\to U\) for the arrow. Thus \(U\) is the unique simple submodule. Since \(\det U=\lambda_\ell\xi_\ell\ne\mu\), it is Lagrangian. A framing of \(U\) determines the quotient framing by the pairing. Lagrangian splittings give symmetric cocycles modulo symmetric coboundaries with coefficients
\[
 \operatorname{Sym}^2 U\otimes\mu^{-1}
 =k(1)\oplus\operatorname{Ind}_{E/F}(\alpha(1)).
\]
In the inducing basis these give the cross term and the two diagonal terms respectively.

With local conditions \(g\) over \(S\) and \(f\) elsewhere, the scalar space is the space of \(S\)-units tensored with \(k\). Valuations surject onto \(k^s\) by finiteness of the ideal class group, leaving \(d-1\) unit coordinates. By Shapiro and the companion's residue isomorphism the other space is the sum of the \(a+2b\) residue lines over \(S\). Indeed [Newton–Thorne, Theorem 5.7](https://ems.press/content/serial-article-files/32858#page=46) kills the dual global finite Selmer group for \(\alpha^{-1}\). Poitou–Tate gives surjectivity and Greenberg–Wiles gives zero kernel because the \(d\) tangent dimensions cancel the complex-place terms. At a coefficient place the ordinary Weil ratio is trivial. The crystalline Frobenius cycles the rank-one components with product one, so the cokernel of \(1-\varphi\) on \(D_{\rm cris}(\alpha^{-1})\) is one-dimensional. Its dual is the residue line by [Bloch–Kato, §3.8](https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf#page=22). This uses no triviality of the local Galois ratio. The monodromy map of the companion identifies the residue with the arrow.

### Local rank conditions

Write \(M=\left(\begin{smallmatrix}A&B\\B&C\end{smallmatrix}\right)\) for the arrow in paired coordinates. At a split place the three entries are independent. Rank one gives exactly \(C^\circ\).

At a nonsplit place take \(w\in W_{F_v}\setminus W_{E_u}\). In an inducing basis the ordinary low Weil action is
\[
 R(w)=\begin{pmatrix}0&t\\1&0\end{pmatrix},\qquad
 t=\mathrm{WD}(\lambda_\ell)(w)\ne0 .
\]
Indeed the inducing Weil character at \(w^2\) equals the transferred character at \(w\). The quotient action is \(t\nu(w)^{-1}R(w)^{-t}\). The relation \(r(w)Nr(w)^{-1}=\nu(w)N\) therefore cancels the norm and gives
\[
 R(w)MR(w)^t=\begin{pmatrix}t^2C&tB\\tB&A\end{pmatrix}=tM,
 \qquad C=A/t,\qquad \det M=A^2/t-B^2 .
\]
Restriction and first projection give local Shapiro, so \(A\) detects the induced residue. The scalar residue independently controls \(B\). Choosing \(\sqrt t\) in \(k\), both \(A/\sqrt t+B\) and \(A/\sqrt t-B\) must be nonzero. This is a two-dimensional torus, also when \(v\mid\ell\).

At nonsplit places the two low Weil characters differ by \(\xi_v\), and full rank makes both matching arrows nonzero. At split places both grades are scalar and rank determines the linear class. The fixed-multiplier isometry argument applies in both cases. The self-adjoint ratio of two transported alternating forms commutes with the Weil action and \(N\), so a polynomial square root corrects a linear intertwiner to an isometry.

### Common quotient and twist

Schur's lemma gives \(z\) on \(U\) and \(z^{-1}\) on the paired quotient. Thus the action on all extension coordinates, including global units, is multiplication by \(z^2\). Every such change occurs. No equivariant shear survives since \(\operatorname{Hom}_{\Gamma_F}(Q,U)=0\). The stabilizer is \(\{\pm1\}\). Squares exhaust \(k^\times\), so forgetting the frame removes exactly one dimension from \(d-1+2s\). The punctured cone is smooth with dense rational chart \(A\ne0,\ C=B^2/A\). Normalizing any nonzero ambient coordinate gives local sections of the common scaling action, proving smoothness and rationality of the irreducible projective image.

A twist preserving multiplier and good classes is quadratic or trivial and preserves \(U\) by weight. Exchanging its two inducing characters would force \(\alpha^2=1\), excluded by regularity. Only \(1,\xi_\ell\) remain. The intertwiner \(J=\operatorname{diag}(1,-1)\) on \(U\), with inverse transpose on the quotient, sends \(M\) to \(JMJ^t\). It negates the entire scalar summand including units and fixes the induced summand. The projective fixed locus is the disjoint union of its two permitted eigenspaces intersected with the fibre.

* Pure scalar classes occur exactly when \(b=0\). All scalar residues are then nonzero and the dimension is \(d+a-2\).
* Pure induced classes require nonzero amplitude at every nonsplit place and exactly one nonzero diagonal entry at each split place. They give \(2^b\) copies of \((\mathbb G_m)^{s-1}\).

Twisting is an additional involution on isometry classes. It is not part of the common projectivization.
