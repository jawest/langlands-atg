# Inner special linear groups: matrix self-twist projector

**Reviewed mathematical result, 30 December 2026.** Read with the [referee and arbitrary-center extension](SLN-DISCRETE-RESTRICTION-REFEREE.md), including its rigorous spectral measure and norm-quotient arguments. This extends the automorphic [split discrete restriction argument](SLN-DISCRETE-RESTRICTION.md) to every inner form of special linear groups, including the entire residual spectrum. It is a paper-level reduction to classical spectral and restriction theorems, not a new assertion of global arithmetic reciprocity, a priority claim, or a Lean check. In particular the exact global normalizing scalar below must not be silently identified with a product of local packet labels.

## 1. The correct base and statement

Let \(A=M_m(D)\) be a central simple algebra of degree \(n=m\deg D\) over any number field \(F\), \(G=A^\times\), \(H=\ker(\mathrm{Nrd})\). Write \(J^+\subset\mathbf A_F^\times\) for idèles positive at the real places where \(A\) is nonsplit, and \(F^+=F^\times\cap J^+\). The reduced-norm theorem locally and Hasse–Schilling–Maass globally identify the images as \(J^+\) and \(F^+\). In particular
\[
 B=F^+\backslash(J^+\cap(\mathbf A_F^\times)^1)
   \simeq F^\times\backslash(\mathbf A_F^\times)^1
\]
is compact: surjectivity of the second map follows by adjusting the finitely many real signs by weak approximation, and injectivity by positivity. The identity fibre of the norm map
\(G(F)\backslash G(\mathbf A)^1\to B\) is exactly \(H(F)\backslash H(\mathbf A)\); use the global reduced-norm theorem to lift the rational norm of a representative of the identity. This step cannot be omitted at a quaternionic real place, where a negative number is not a reduced norm.

Take \(\Pi\) in the unitary discrete automorphic spectrum of \(G\), modulo unitary global reduced-norm twists, and an actual irreducible restricted-product constituent \(\sigma\) of its abstract restriction to \(H(\mathbf A)\). Define
\[
 X_\Pi=\{\lambda\in\widehat B:\Pi\otimes(\lambda\circ\mathrm{Nrd})\simeq\Pi\},
 \qquad E_{\Pi,\sigma}=\operatorname{Hom}_{H(\mathbf A)}(\sigma,\Pi).
\]
The latter is the **finite-dimensional Hilbert multiplicity space in abstract restriction**, not the automorphic multiplicity space of \(\sigma\). It may have dimension greater than one for nonsplit inner forms. On the actual ambient automorphic model multiplication by \(\lambda(\mathrm{Nrd}\,g)\) defines a genuine unitary action \(T_\lambda\) for \(\lambda\in X_\Pi\). Its action \(U_\lambda\) on \(E_{\Pi,\sigma}\) is genuine as well.

**Theorem (reviewed with the referee supplements).** The exact discrete multiplicity of any irreducible unitary \(\sigma\) is
\[
 m_{\mathrm{disc}}^H(\sigma)
 =\sum_{[\Pi]}\dim E_{\Pi,\sigma}^{X_\Pi}
 =\sum_{[\Pi]}\frac{1}{|X_\Pi|}
               \sum_{\lambda\in X_\Pi}\operatorname{tr}(U_\lambda).
\tag{1}
\]
Only orbits containing the abstract constituent contribute; zero spaces contribute zero. Restricting the sum to cuspidal or residual ambient data yields the corresponding separate multiplicity. The formula uses actual ambient automorphic models and so also applies to nongeneric residual and cuspidal data. It does not say that a projective Galois parameter has a geometric global lift to \(G\)'s dual.

## 2. Proof of the matrix identity

Local restriction is a finite sum with finite multiplicities. Indeed \(HZ\) has finite index in \(G(F_v)\) modulo the center, since the local norm quotient modulo \(n\)-th powers is finite; use local Clifford theory, or the full local correspondence of Aubert–Baum–Plymen–Solleveld for the nonarchimedean places. The center acts by a character. At archimedean places the quotient by the center and \(H\) is cyclic of order at most two (trivial for the nonsplit real factors). At almost every finite place \(A\) splits and the unramified representation has a unique spherical restriction constituent of multiplicity one. Hence the abstract global restriction of \(\Pi\) is a Hilbert direct sum of products of local constituents, with multiplicity space \(E=\bigotimes_v E_v\), all but finitely many factors one-dimensional. Smooth tensor vectors are dense in each constituent.

By Badulescu–Renard's discrete multiplicity-one theorem for all inner forms, including real nonsplit forms, the global intertwiner \(T_\lambda\) preserves the actual single copy of \(\Pi\) when \(\lambda\in X_\Pi\). The common central character forces \(\lambda^n=1\) on \(B\). At all good split places self-twists are unramified by the local GL correspondence and scalar inertia. Bounded order and fixed ramification set imply that \(X_\Pi\) is finite by class field theory. Multiplication operators multiply exactly, so \(U_\lambda\) is a genuine representation of this finite abelian group even though individual local intertwiners can be projective.

Use the same disintegration as in §3 of the split note. Smooth vectors have finite right stabilizers at finite places; the image of those stabilizers under reduced norm is open. The connected archimedean norm-one center maps onto the connected archimedean norm-one idèles under the \(n\)-th power map. Thus the fibre squared norm is locally constant on the compact base and finite on every fibre. Fourier coefficients of the identity restriction norm vanish outside the finite group of self-twists by ambient discrete orthogonality. With normalized base measure, polarization gives on the whole isotypic summand \(\sigma\otimes E\)
\[
 R_\Pi^*R_\Pi=\sum_{\lambda\in X_\Pi}
                          1_\sigma\otimes U_\lambda
             = |X_\Pi|\,1_\sigma\otimes P_E,
 \qquad P_E=\frac1{|X_\Pi|}\sum_{\lambda\in X_\Pi}U_\lambda .
\tag{2}
\]
The adjoints in Fourier inversion can be removed by inversion in the group. This is initially an identity of quadratic forms on dense smooth tensor vectors; it implies bounded extension on each isotypic summand. The operator \(P_E\) is the orthogonal projection onto \(E^{X_\Pi}\). Hence restriction annihilates the complement and is a scaled isometry on \(\sigma\otimes E^{X_\Pi}\). Its image is closed and contains exactly \(\operatorname{rank}P_E\) copies of \(\sigma\). Distinct abstract isotypic summands are orthogonal, and cross-orbit images are orthogonal by the same Fourier argument with the local continuity at the identity from the split note. Unit twists within an orbit are literally identical on the identity fibre. This proves the image and rank statements, not yet exhaustion.

## 3. Exhaustion, including real ramification and separation of cuspidal data

Suppose a discrete \(H\)-copy lies in the orthogonal complement of the span of all discrete restriction images. Its smooth vector \(u\) has a fixed quadratic derived Casimir eigenvalue at an infinite place. Choose a measurable section of the compact norm base and extend \(u\) to the ambient fibres, with a bounded nonzero scalar weight on the base if desired. This gives a nonzero ambient \(L^2\)-vector orthogonal to every ambient discrete model (fibrewise orthogonality to right translates), with the same Casimir eigenvalue distributionally. Inner conjugation, and the possible disconnected real component, preserve the Casimir. Smoothing by right convolution preserves both assertions.

For the ambient global continuous spectrum use the usual Langlands spectral decomposition by proper Levi discrete data and positive-center norm parameters. A proper Levi of \(M_m(D)^\times\) has blocks \(M_{m_i}(D)^\times\), \(m=\sum m_i\), \(r\ge2\); its absolute block ranks are \(n_i=m_i\deg D\). The same partition remains a proper parabolic at every real or complex place, including at a nonsplit real place (each block is quaternionic there). The quadratic infinitesimal-character leading term in the relative imaginary inducing parameters \(t_i\) is a nonzero scale times
\[
 -\sum_i n_i(t_i-\bar t)^2,\qquad
 \bar t=\frac{1}{n}\sum_i n_i t_i .
\]
At a quaternionic place complexify the real derived Lie algebra to type \(A_{n-1}\); the reduced norm shifts all \(n_i\) coordinates in each block by the same nonzero multiple of \(it_i\), so the formula remains valid. This polynomial is nonconstant on the \(r-1\) relative directions. Consequently every fixed Casimir eigenvalue has Lebesgue-null locus in each continuous family (discrete Levi data countable, finite Weyl association quotient). There is no nonzero such ambient \(L^2\) Casimir eigenvector in the continuous spectrum. If \(m=1\), there are no proper \(F\)-parabolics and this continuous spectrum is absent instead. This contradiction proves exhaustion, by the precise spectral measure and weak-generator argument of referee Lemmas 4.3–4.4.

There is also a direct separate cuspidal exhaustion proof, useful to avoid assuming a genericity theorem for inner forms. Every rational proper parabolic of the inner GL group and of its derived group corresponds, and their unipotent radicals are literally the same. Restriction of an ambient cusp is therefore cuspidal. Conversely, if a derived cusp has a copy orthogonal to the restriction of all ambient cusps, the measurable extension constructed above lies in the ambient cuspidal subspace: at each fibre its integral along any rational unipotent radical vanishes because the extended fibre is the original cusp (with right argument shifted by the section). Fubini and the disintegration make this assertion in the usual \(L^2\) realization of the cusp subspace. It is a nonzero cusp orthogonal to all ambient cusps, a contradiction. Residual ambient images are orthogonal to these by cross-orbit orthogonality. Thus the two parts of (1) are separate, including anisotropic groups where every discrete representation is cuspidal in the absence of proper rational parabolics.

## 4. Exact local-to-global normalization, and what remains

For each \(\lambda\in X_\Pi\), choose unitary local intertwining operators \(A_v(\lambda)\) for the actual twist, normalized to fix the spherical vector wherever the data are unramified. Their tensor product is defined on \(\Pi\); Schur's lemma compares it with the actual multiplication operator by a single scalar \(c(\lambda)\):
\[
 T_\lambda=c(\lambda)\bigotimes_v A_v(\lambda),\qquad
 \operatorname{tr}(U_\lambda)=
    c(\lambda)\prod_v\operatorname{tr}(A_v(\lambda)|_{E_v}).
\tag{3}
\]
Here the restriction symbol on \(E_v\) means the induced endomorphism of the multiplicity space, not the entire infinite-dimensional local representation. Tensor choices can be changed by phases, which exactly cancel against \(c(\lambda)\); the expression is invariant. One may determine \(c(\lambda)\) by a single nonzero matrix coefficient comparison in the *ambient* automorphic realization, without knowing whether the derived constituent occurs. In the split generic cusp case rational Whittaker normalization identifies it, and split residual data can use the induced Whittaker normalization from their cusp seed. There is no blanket Whittaker normalization for a nonsplit inner GL group. For general inner forms the local projective intertwiners and the scalar in (3) must be kept, or determined from an appropriate global normalization theorem such as the precise Hiraga–Saito formulas where applicable.

A small test illustrates why the finite matrix operation matters. Let \(X=C_2^2\) and use the real Pauli matrices
\[
 Z=\begin{pmatrix}1&0\\0&-1\end{pmatrix},\qquad
 S=\begin{pmatrix}0&1\\1&0\end{pmatrix}.
\]
Both may be local projective intertwiners: \(ZS=-SZ\). On two such multiplicity factors the tensor operators \(Z\otimes Z\), \(S\otimes S\) commute and square to the identity. The averaged projector has trace one, not four, since the three nonidentity tensor operators have trace zero. Its image is the line spanned by \(e_1\otimes e_1+e_2\otimes e_2\). This is a finite linear-algebra test, not an asserted arithmetic realization. It shows why replacing the tensor character or trace by a product of local multiplicities is invalid, and why local cocycles cannot simply be dropped.

**Use for reciprocity.** Once the ambient inner-GL full-closure dossier is independently accepted, (1) provides an exact automorphic discrete-fibre membership and multiplicity test for lifted projective arithmetic parameters of all inner \(SL_n\). It is not sufficient for the full closure criterion: arbitrary projective Galois lifting, full local arithmetic enhancement on the nonliftable locus, and an intrinsic comparison of global normalizations and packets remain separate. Continuous/discrete-decorated induction on the derived side is also separate. Do not increment the Full or Lean meter from this draft.

### Sources and review checklist

* [Badulescu–Renard, *Unitary dual of GL(n) at archimedean places and global Jacquet–Langlands correspondence*, §18](https://arxiv.org/abs/0905.4143): ambient full discrete spectrum and multiplicity one, including real division places.
* [Aubert–Baum–Plymen–Solleveld, *The local Langlands correspondence for inner forms of SL(n)*](https://arxiv.org/abs/1305.2638): local restriction and enhanced correspondence, including multiplicity spaces. For the global formula compare Hiraga–Saito, *On L-packets for inner forms of SL(n)*, Memoirs AMS 215 (2012), especially the restriction and inner-form multiplicity chapters; no novelty is claimed relative to those results.
* [Hasse–Schilling–Maass reduced norm theorem, statement reproduced in Pacific J. Math. 292 (2018)](https://msp.org/pjm/2018/292-2/pjm-v292-n2-p11-s.pdf). Use norm-one idèles, not positivity at every archimedean place.
* Independent review should verify the Haar disintegration and archimedean norm-one lifts, exact continuous spectral measure and Casimir expression (including real quaternionic factors), the \(L^2\) cusp extension, and that (3) does not define a circular normalization by the target occurrence.
