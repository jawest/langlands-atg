# Reverse type A: exact fixed-projective ambiguity and a quaternionic overcount

*Reviewed mathematical addendum to the [arbitrary-signature existence result](REVERSE-ARBITRARY-SIGNATURE.md), drawing on the [independent reverse-imprimitive proof and controls](https://github.com/jawest/langlands-atg/blob/a4f75792d57e8bcb836785e08892cf1d369a8b84/research/reductive-reciprocity/REVERSE-IMPRIMITIVE-EXISTENCE.md). The reverse GL input means the classical interpretation of the pinned gln statement, not an integrated Lean proof. We state the ambiguity result on the fixed actual ambient cuspidal locus, not for arbitrary parameters having the same weak Satake conjugacy classes.*

## 1. Two distinct issues: existence and the arithmetic scalar self-twist group

The arbitrary-signature theorem already removes Lie-irreducibility and handles arbitrary centers with split type-A restriction-of-scalars adjoint factors (and the named cuspidal inner-transfer locus). A useful independent explanation of its common adjoint parameter is found in §2 of the reverse-imprimitive note: compare two normalized auxiliary GL partners on a compositum where the restricted representation stays irreducible. The ratio of their prescribed archimedean correcting characters is an actual algebraic Hecke character. By cofinite GL matching its Galois avatar identifies the two representations up to that *particular* twist. In their respective fixed-extension inverse constructions the conjugation intertwiners then differ only by a scalar, by Schur. A third auxiliary field can be chosen disjoint from the finitely many quadratic self-twists of each of two given partners, so the comparison extends to every admissible auxiliary field. It does not assume a common projective conjugator on a smaller triple intersection with an unknown component field.

One important source precision: the pinned [reciprocity statement](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/AllWeights/GaloisRepresentations/AutomorphicToGalois/Statement.lean#L13-L52) defines Matches using the cofinite filter, not just density one. In a restriction-of-scalars argument, density-one comparison over the larger field alone may miss positive-density sets of primes in the smaller field that have larger residue degrees upstairs. Cofiniteness avoids that loophole.

In the setting of the reverse-imprimitive note §1, let \(\Pi\) be one fixed ambient GL cusp over \(D\), \(\beta:\Gamma_D\to PGL_n\) its canonical projective parameter from the fixed-extension inverse, and \(S_\beta\) its projective centralizer. For \(y\in S_\beta\), let \(\eta_y\) be the scalar commutator of a linear lift of \(y\) with lifts of \(\beta\).
Then
\[
 S_\beta \ \simeq\ \{\eta:\Pi\otimes\eta\simeq\Pi\},
 \qquad y\longmapsto \eta_y .
\]
Here the right side is identified by class field theory; it consists of finite-order characters. This follows as in §3 of the independent note: the scalar commutator lies in \(\mu_n\); it is injective by irreducibility over one admissible quadratic field. It is trivial on the kernel of the component group by connectedness. An automorphic self-twist gives an intertwiner for the normalized GL partner over each admissible quadratic field. Comparing the fixed-field inverse identities shows that it centralizes the common projective section, and its scalar commutator differs from the given twist by at most the quadratic character of that auxiliary field. Choosing two independent fields disjoint from the component field rules out this difference: their product character is nontrivial on the component kernel, whereas the commutator characters are trivial there. Conversely a projective centralizer commutator fixes the GL partner over each auxiliary field by Schur comparison and fixes the corresponding GL base change by strong multiplicity one. The cyclic base-change fibre theorem (see [Badulescu–Henniart, Theorem E](https://arxiv.org/pdf/1605.06948)) leaves only the original cusp or its twist by the auxiliary quadratic character. Two independent fields as before rule out the latter being a nontrivial ambiguity. Hence exact admissibility is absence of the corresponding quadratic self-twist, not Lie-irreducibility. This is a refinement of the arithmetic normalization, not a new general existence theorem.

## 2. The correct quotient

Return to the notation for arbitrary centers and split restriction-of-scalars factors. Fix an actual ambient cusp, its common adjoint parameter \(\beta\), and one weak matching geometric section \(\phi_0\). Fix the finite Galois extension \(F_*\) containing the root splitting field, all coordinate component fields and the normal closures of the coordinate fields as in the reverse proof; put \(G_*=\operatorname{Gal}(F_*/F)\), \(C=Z(\widehat H)\). On this fixed projective locus the weak-matching section classes form a torsor under
\[
 \frac{A_w(\beta)}{\delta(S_\beta)},\qquad
 A_w(\beta)=\{[c]\in H^1(G_*,C):\
 c(\gamma)\phi_0(\gamma)^{ss}\sim_{\widehat H}\phi_0(\gamma)^{ss}
 \ \text{for all }\gamma\in\Gamma_F\}.
\]
The induced adjoint centralizer \(S_\beta=Z_{\widehat H_{\rm ad}}(\beta)\) maps to \(H^1(G_*,C)\) via
\[
 \widetilde y\phi_0\widetilde y^{-1}=\delta(y)\phi_0.
\]
Here \(\delta(y)\) denotes a class; changing the central lift changes only a coboundary.

Proof: any two such sections with the same adjoint projection differ by a central cocycle. On the kernel of \(G_*\), the relevant coordinate projective images are connected; every linear component is a scalar translate of its identity component, hence its trace is not identically zero. At a relative density-one set among split good primes, simultaneous nonzero coordinate traces and the torus comparison force the central difference to be one by the split-prime cancellation argument of [THREE-CM §6](THREE-CM-PATCHING.md#6-stronger-existence-proof-finite-menu-of-central-twists-no-twisted-trace-comparison). Chebotarev forces its restriction to the kernel to be trivial. The same applies to a global conjugate of \(\phi_0\) by a lift of an adjoint centralizer element; thus \(\delta(S_\beta)\) lies in \(H^1(G_*,C)\). Inflation is injective here because the kernel acts trivially on \(C\).

Semisimple conjugacy of the twisted elements is a closed condition detected by invariant functions on each component. Frobenius elements in a density-one set are dense for this purpose, since every nonempty open conjugacy-invariant condition contains a positive-density Chebotarev set. Thus weak matching is equivalent to membership in \(A_w\). Centrality gives closure under multiplication and inverse: the conjugators witnessing the two separate central twists can be composed, and a conjugator witnessing a twist also witnesses its inverse after reversing it. Finally simultaneous conjugacy of two twists is equivalent to their difference being \(\delta(y)\) for an adjoint centralizer element \(y\). This proves the torsor formula. Every finite twist admitted here is geometric, since after finite extension the twist is trivial.

One always has \(\Sha^1_\omega(G,C)+\delta(S_\beta)\subset A_w(\beta)\), with \(G=\operatorname{Gal}(F_H/F)\) acting on \(C\), by inflation and cyclic triviality; the latter classes are conjugate by central elements separately on every cyclic coset. The converse inclusion is false on this general locus; see §4 below. Under a strong matching hypothesis, use a strongly matching base section and replace \(A_w\) by the subgroup defined by matching full local WD at every finite place (including \(N\)). It is again a subgroup for the same centrality reason, and the denominator is the same.

## 3. Explicit overcount even on a classical dihedral source

Take \(F=\mathbf Q,\ K=\mathbf Q(\sqrt2,\sqrt3)\) with \(V=\operatorname{Gal}(K/F)=C_2^2\). There is a totally real Galois quaternion extension of \(F\) with \(K\) as its biquadratic quotient:
\[
 N=K(\sqrt{(2+\sqrt2)(3+\sqrt3)}).
\]
To check the group, write \(t^2=(2+\sqrt2)(3+\sqrt3)\). Lifts of the two involutions of \(K\) act on \(t\) by multiplication by \(\sqrt2-1\) and \((\sqrt3-1)/\sqrt2\), respectively, while changing the indicated radicals. Each multiplier times its conjugate is \(-1\). In particular \(t\notin K\); otherwise applying an order-two automorphism of \(K\) twice would negate \(t\), a contradiction. The two lifts have square the central sign change and anticommute because changing the sign of \(\sqrt2\) changes the second multiplier's sign whereas the second involution fixes the first multiplier. Thus the extension is \(Q_8\). All conjugates of the radicand are positive, so it is totally real.

The faithful determinant-one two-dimensional representation \(u\) of \(Q_8\) is induced from any of its index-two cyclic subgroups. Classical quadratic automorphic induction gives a dihedral cusp on \(GL_2/\mathbf Q\), trivial central character, archimedean parameter trivial on \(\mathbf C^\times\) (both real characters are trivial here). It descends to \(PGL_2\); this is an L-algebraic cusp in the weight-zero convention.

Let \(T=R^1_{K/F}\mathbf G_m\), so \(\widehat T=(\mathbf G_m)^V/\mathbf G_m\) with permutation action. Choose a nontrivial sign character \(\lambda_0\) of \(V\), and write \(L(\lambda_0)=[(\lambda_0(x))_{x\in V}]\). It is fixed in \(\widehat T\), since a translate differs only by a diagonal scalar. Define \(H\) by its dual
\[
 \widehat H=(SL_2\times\widehat T)/\langle(-1,L(\lambda_0))\rangle .
\]
Its adjoint factor is split type A on the original side, and the dual center is \(C\simeq\widehat T\). Pull the dihedral cusp back along \(H\to H_{\rm ad}=PGL_2\), taking an irreducible cuspidal constituent; its weak parameter is \(\phi_0=[u,1]\) by the central-map Satake comparison. The projective parameter is \(qu\). We consider this specific fixed projective locus, not the fibre over every possible ambient choice.

By the diagonal short exact sequence for \(\widehat T\) and Shapiro,
\[
 H^1(V,\widehat T)\simeq H^2(V,\overline{\mathbf Q}_\ell^\times)\simeq C_2.
\]
All classes are cyclically trivial, as the corresponding cyclic second cohomology groups vanish. The projective centralizer of \(qu\) is \(V\), with commutator characters precisely the four sign characters of \(V\). For \(y\in V\), let this character be \(\epsilon_y\). The central commutator of \(u\) contributes the class of the cocycle \(\gamma\mapsto L(\lambda_0)^{e_y(\gamma)}\), with \(\epsilon_y=(-1)^{e_y}\). Its image under the connecting map to \(H^2(V,\overline{\mathbf Q}_\ell^\times)\) is the cup product of the two sign characters (up to inversion, immaterial at order two). Indeed lift the cocycle to the function of \(x\in V\) given by \(\lambda_0(x)^{e_y(g)}\); its coboundary contributes the constant scalar \(\lambda_0(g)^{e_y(h)}\). The alternating commutator is nontrivial exactly when \(\epsilon_y\) and \(\lambda_0\) are independent. Exactly two of the four characters have this property, as checked also by direct finite evaluation of the four cup products. Hence
\[
 \delta(S_\beta)=H^1(V,C)=\Sha^1_\omega(V,C).
\]
The quotient in §2 is trivial: there is **one** weak-matching parameter class on this locus, whereas counting \(\Sha^1_\omega\) alone gives two. The distinct-looking twists by its nonzero class are literally simultaneously conjugate. In any strong-matching fibre on the same locus the number is likewise one if the fibre is nonempty.

The example does not contradict the older Lie-irreducible uniqueness theorem; the identity component here is trivial. It explains why removing Lie-irreducibility from existence does not remove it for free from the prior ambiguity formula. The independent note reports further finite searches for strict containment in the opposite direction, without finding a counterexample. Those searches have not been rerun in this publication. The general equality is false, as §4 explains; a rank-uniform effective weak and strong ambiguity computation remains a research objective.

## 4. The opposite strict inclusion, already in the split quaternion family

The equality \(A_w=\Sha^1_\omega+\delta(S_\beta)\) is in fact **false**. The earlier [split \(SL_8/\mu_4\) locally cyclic CM quaternion construction, §§1–3](SLN-COMPONENT-AMBIGUITY.md#2-two-explicit-rank-eight-cm-quaternion-fields-over-q) gives a counterexample on precisely the fixed actual ambient cuspidal locus under discussion. (The two quaternion examples in this note and that one are different.)

Use the field \(L_2\) and the actual induced cusp \(P=\mathrm{AI}_{L_2/\mathbf Q}\psi\), with the fixed determinant-one parameter \(r\) and projective coordinate \(qr\) of that construction. This \(H=SL_8/\mu_4\) is split, so the root-action group \(G\) is trivial and \(\Sha^1_\omega(G,C)=0\). Here \(C=Z(SL_8/\mu_2)=\mu_4\), and the arithmetic component group \(G_*=\operatorname{Gal}(L_2/\mathbf Q)=Q_8\). All scalar self-twists on the fixed actual GL cusp are the four sign characters of \(Q_8\). Under the map to the center of \(SL_8/\mu_2\), their images are their squares, so \(\delta(S_\beta)=0\). In contrast Theorem 1 there gives exactly
\[
 A_w=\operatorname{Hom}(Q_8,\mu_4)\simeq C_2^2.
\]
Indeed every nontrivial sign is supported on order-four components of the monomial projective closure, where the characteristic polynomial is a polynomial in \(T^4\), allowing multiplication by \(i\) in a linear lift. This is the nontrivial \(-1\) central twist after quotienting by \(\mu_2\). Since every local decomposition group of \(L_2\) is cyclic, each such sign has a local square root when nontrivial, realized by scaling the orbit lines of the restricted induced representation. Theorem 2 there gives simultaneous local conjugacy at every finite place, so \(A_s=A_w\) in the full local-comparison setting. The four distinct global classes are realized by the fixed ambient cusp of Theorem 3, not merely by abstract projective tensors.

Thus the two errors one could make in counting central parameters are independent: §3 has a nonzero cyclically trivial class removed by **global simultaneous conjugacy**, while this split example has extra **elementwise conjugacy** classes not coming from cyclic triviality or global conjugation.

The same strictness persists if one insists on a connected dual center. Form
\[
  \widehat H'=(\widehat H\times\mathbf G_m)/\{(z,z^{-1}):z\in\mu_4\},
\]
where \(\widehat H=SL_8/\mu_2\) is embedded by \(h\mapsto[h,1]\). Its center is \(\mathbf G_m\), with the old center embedded as \(\mu_4\). It has the same adjoint group, is split, and its quotient by the embedded \(\widehat H\) is a split torus. Every conjugator in \(\widehat H'\) is represented by an old-group element times a central element. Consequently both elementwise matching and simultaneous conjugacy of the four old parameters are exactly the same after embedding. In fact a central twist of an embedded parameter satisfying elementwise conjugacy must project trivially to the abelian quotient, so it takes values in the old \(\mu_4\). No extra central twists are admitted by the enlargement. Dually \(H'\to H\) has a split multiplicative kernel; Hilbert 90 gives surjectivity on rational and local points (and adelically), and pullback of the chosen actual cusp preserves cuspidality and compares its weak Satake classes by the central embedding. Keep the same specified projective coordinate. The old four classes, and no others on that fixed matching locus, survive. This argument requires no new numerical search. It does not assert that a bounded rank formula for arbitrary coupled centers follows.

For the [exact finite cycle criterion](REVERSE-AMBIGUITY-CYCLE-CRITERION.md) for weak and simultaneous ambiguity, see the follow-on theorem; it retains coupled center and permutation action and supplies corrected arithmetic examples.
