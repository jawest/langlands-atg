# Graded Weil–Deligne degenerations with a fixed classical similitude

**Status (31 December 2026).** A local linear-algebra bridge, using the existing type-A symmetric-quiver degeneration theorem of Boos–Cerulli Irelli. This is not a new proof of that theorem, a kernel-checked Lean result, or a proof of parabolic constituent occurrence. It supplies a direct way to pass from the actual GL filtration in the pinned gln statement to the symplectic Vogan orbit-closure condition used in the [odd-SO dossier, revision cdd4a07](https://github.com/jawest/langlands-atg/blob/cdd4a078721e9f616d3da2536688b875dd0fe770/research/reductive-reciprocity/SPLIT-ODD-SO-ARTHUR-CLOSURE.md) and clarifies the filtration issue in the [GSp4 referee audit](https://github.com/jawest/langlands-atg/blob/bcc076d7844841c7b4214358f2980d4a4d2afde7/research/reductive-reciprocity/GSP4-FULL-CLOSURE-REFEREE.md). It applies equally to arbitrary finite-place inertia and arbitrary similitudes.

## 1. Statement

Let \(W=W_K\) be the Weil group of a nonarchimedean local field \(K\), \(\nu=|\cdot|_K\), and let \(r:W\to\mathrm{GL}(V)\) be a Frobenius-semisimple complex Weil representation with finite inertia image. Fix a nondegenerate alternating bilinear form \(B\) and a character \(\mu\) with
\[
 B(r(w)x,r(w)y)=\mu(w)B(x,y).
\]
Define the affine space and its two acting groups
\[
 X_r=\{N\in\operatorname{End}(V):r(w)Nr(w)^{-1}=\nu(w)N\},\qquad
 X_{r,B}=X_r\cap\mathfrak{sp}(V,B),
 \qquad H=Z_{\mathrm{GL}(V)}(r),\quad H_B=Z_{\mathrm{Sp}(V,B)}(r).
\]
All elements of \(X_r\) are nilpotent: their arrows advance along finite subsets of \(\nu^{\mathbf Z}\)-orbits of irreducible Weil types. This uses the convention with \(\nu(\mathrm{Frob}_{\rm geom})=q^{-1}\); reversing that convention reverses all paths.

For \(N,N_0\in X_{r,B}\), the following are equivalent:
1. \(N_0\in\overline{H_B N}\).
2. \(N_0\in\overline{H N}\).
3. For every pair of irreducible types \(S_i,S_{i+k}=S_i\otimes\nu^k\) in one twist orbit, the rank of the restriction of \(N_0^k:V[S_i]\to V[S_{i+k}]\) is at most the corresponding rank of \(N^k\).

All closures here are Zariski closures. The analogous statement holds for nondegenerate *symmetric* \(B\) with the full isometry group \(\mathrm O(V,B)\). It does not claim the analogous assertion for a prescribed oriented \(\mathrm{SO}(V,B)\)-orbit.

**Filtration corollary.** Suppose the two Frobenius-semisimple WD parameters have the same fixed similitude and the underlying GL parameter of \(N_0\) is associated graded for some WD-stable GL flag on the parameter of \(N\). Then (1) holds. The flag itself need not be isotropic, and one need not select a functorial symplectic comparison flag in the WD category.

## 2. Proof: reduce to ordinary and symmetric equioriented type-A quivers

Write \(V=\bigoplus_S S\otimes M_S\), with the sum over irreducible Weil types and multiplicity spaces \(M_S\). Semisimplicity of \(r\) follows from finite inertia and Frobenius semisimplicity: some power of Frobenius centralizes inertia; decompose its eigenspaces, rescale Frobenius on each to finite order, and use complete reducibility of the resulting finite-image representation.

No nonzero integer twist of an irreducible finite-dimensional Weil type is isomorphic to itself. Indeed determinant comparison at Frobenius would give \(q^{k\dim S}=1\). Consequently, choose a representative \(S\) per twist orbit, write \(S_i=S\otimes\nu^i\), and identify its common underlying vector space across twists. Schur's lemma gives
\[
 N|_{S_i\otimes M_i}=1_S\otimes a_i,\qquad a_i:M_i\longrightarrow M_{i+1}.
\]
After padding missing vertices by zero, each finite orbit is an equioriented type-A quiver. The group \(H\) acts exactly by products of the vertex basis-change groups.

The involution \(S\mapsto S^\vee\otimes\mu\) reverses these chains. If two orbits are exchanged, the multiplicity spaces of one are paired perfectly with the reversed dual multiplicity spaces of the other; skew-adjointness of \(N\) determines the other chain by negative transposes. On such a pair of chains, \(H_B\) acts as the full product of general linear groups on the first chain, determining the action on its partner.

If a twist orbit is fixed, choose \(S\) and \(c\in\mathbf Z\) such that \(S^\vee\otimes\mu\simeq S\otimes\nu^c\). The index involution is \(i\mapsto c-i\). Choose a nondegenerate Weil-equivariant \((\mu\nu^{-c})\)-valued form \(b_S\) on \(S\). It exists by the displayed irreducible self-duality, is unique up to scalar, and has symmetry sign \(s=\pm1\) by Schur's lemma. Then on this chain the restriction of \(B\) has the form \(b_S\otimes b\), where \(b\) is a nondegenerate graded pairing on the multiplicity spaces, coupling \(M_i\) only with \(M_{c-i}\) and having symmetry sign \(-s\) in the alternating case (or \(s\) in the symmetric case). This includes the situation in which an alternating total form gives a *symmetric* multiplicity form because \(S\) itself has alternating sign. The adjointness relation is precisely \(b(a_i x,y)=-b(x,a_{c-i-1}y)\). The group of graded isometries of \(b\) is the corresponding factor of \(H_B\). There are no other relations on these arrow maps.

Thus the self-dual factors are exactly the signed symmetric quiver varieties of [Boos–Cerulli Irelli, arXiv:2106.08666](https://arxiv.org/pdf/2106.08666), §1, Theorem 7.1 in §7 (printed p.35), with either sign and either parity of the number of vertices. That theorem implies that degeneration between two representations of the fixed signed space under the product of ordinary vertex groups is already degeneration under its graded isometry group. It applies to the whole group, not just a selected identity component. For exchanged pairs, ordinary degeneration on the first factor suffices: the mate is obtained by the same negative-adjoint isomorphism throughout the degeneration. Finite products of these independent orbit-closure statements establish (2) ⇒ (1); the reverse is immediate.

For (2) ⇔ (3), the rank of \(N^k\) restricted to \(S_i\otimes M_i\) is \(\dim S\) times the rank of \(a_{i+k-1}\cdots a_i\). In an ordinary equioriented type-A quiver, path ranks classify orbits and their componentwise order classifies orbit closures. For an exact reference, use the interval multiplicity formula and Hom formulas in [Boos–Cerulli Irelli–Fang–Fourier, arXiv:2405.02739](https://arxiv.org/pdf/2405.02739), Lemmas 2.1 and 2.3, with the Dynkin Hom-order characterization recalled in [Boos–Cerulli Irelli, §4.1 and Corollary 4.3](https://arxiv.org/pdf/2106.08666). For fixed dimensions the Hom inequalities against all intervals are exactly the path-rank inequalities, by Lemma 2.3. This argument does not use the split-type-only constructive statement of Theorem 2.11 of the newer paper.

The filtration corollary now follows without needing a symplectic flag. Split the GL flag as a Weil representation, which is possible by semisimplicity of \(r\), and take a diagonal cocharacter of \(H\) with strictly decreasing integer weights from the first graded factor to the last. The strictly upper triangular blocks of \(N\) tend to zero under conjugation as the parameter tends to zero; the diagonal blocks, i.e. the associated graded WD operator, stay fixed. Thus the ordinary orbit degenerates to the associated graded. If the two invariant forms differ after identifying their Weil modules, they can first be made identical by a Weil-equivariant isometry: on exchanged irreducible types this is the uniqueness of a perfect dual pairing, and on fixed types it is the uniqueness over \(\mathbf C\) of the nondegenerate symmetric or alternating multiplicity form of given dimension. The change of basis commutes with \(r\) and does not change the ordinary orbit. Apply (2) ⇒ (1). \(\square\)

## 3. Application to the actual pinned GL filtration

The precise inputs to use from gln are [Filtered and HasPieces, lines 20–27](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/NonSemisimple/Statement.lean#L20-L27) and [IsAutomorphic.exact, lines 50–52](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/NonSemisimple/Statement.lean#L50-L52). The former is a simultaneous linear block-triangularization of Weil and monodromy matrices; it does not assert preservation of an alternating form by its change of basis. Neither an isotropic flag nor a natural tensor-compatible choice of WD comparison is needed to deduce the orbit closure, once the two parameters are known individually to have invariant forms for the same multiplier.

The usual Frobenius-semisimplification preserves this GL flag and its graded WD pieces. To see the relevant operation explicitly, let \(r(\Phi)=su\) be the commuting semisimple–unipotent decomposition. Both factors are polynomials in \(r(\Phi)\), so preserve the flag and give the corresponding Jordan factors on the graded quotients. The unipotent factor commutes with finite inertia: a power of \(\Phi\) centralizes its finite image and the corresponding power of \(u\) is the unipotent part of that power of \(r(\Phi)\); in characteristic zero a unipotent matrix is a polynomial in such a power. Moreover \(\operatorname{Ad}(u)N=N\), because \(N\) is an eigenvector of \(\operatorname{Ad}(r(\Phi))\). Replacing \(r(\Phi)\) by \(s\) thus keeps the WD relation and the associated graded. If the initial pair preserves the similitude, the unipotent Jordan factor has multiplier one, so the replacement retains the same form and multiplier. This argument is a statement about the classical interpretation, not a Lean proof of the relevant interfaces.

This directly supplies the geometric degeneration gate (N2-geo) in split odd SO and in similar symplectic-valued WD comparisons for GSp and other classical groups. It applies at residue characteristic two because it takes place over the complex coefficient field and uses finite inertia, not tame or unramified hypotheses. It does **not** assert that there exists a target automorphic constituent, that the actual enhancement has nonzero IC-stalk multiplicity, or that pointwise packet choices glue globally. In particular, an unenhanced orbit closure proves neither the local (N2-KL) condition nor the global Arthur sign condition.

## 4. Why total nilpotent ranks are inadequate

The correct local rank signature is the collection of *graded* path ranks, not just the sums \(\operatorname{rank}N^k\) over all grades. In the split SO7 example with four consecutive weights of dimensions \(1,2,2,1\), take one parameter with only the middle symmetric arrow of rank one and another with just the two paired end arrows of rank one. The first has Jordan type \((2,1^4)\), the second \((2,2,1,1)\). Although the second dominates in total nilpotent ranks, its middle path rank is zero and cannot degenerate to the nonzero middle arrow. This recovers D9c of the odd-SO review without an orbit-search algorithm.

For exact finite computation the rank array is also a complete GL orbit invariant: writing \(R_{ij}\) for the multiplicity-space path rank (and \(R_{ii}=\dim M_i\)), the number of interval summands with endpoints \([i,j]\) is the second difference
\[
 m_{ij}=R_{ij}-R_{i-1,j}-R_{i,j+1}+R_{i-1,j+1},
\]
with boundary ranks zero. This gives a simple reusable certificate for checking graded orbit-closure candidates by matrix ranks. The symmetric-quiver theorem is the reason this certificate suffices for the fixed-form **geometric** gate, not merely the underlying GL gate.
