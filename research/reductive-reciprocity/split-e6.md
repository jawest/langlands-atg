# Recognizing split E₆ from the 27-dimensional parameter

Here the automorphic group is **split adjoint E₆**. Its dual is simply connected E₆, and we fix one of that group's two dual 27-dimensional minuscule representations $j:E_6^{\rm sc}\hookrightarrow\mathrm{GL}_{27}$. The dual choice gives a contragredient GL representation. Neither representation descends to the adjoint dual group: the center of order three acts faithfully by scalars.

## Reconstruction from one cubic

Work over an algebraically closed field $k$ of characteristic zero. Identify the 27-dimensional space with three $3\times3$ matrix spaces, with split Albert determinant
$
N(X,Y,Z)=\det X+\det Y+\det Z-\mathrm{tr}(XYZ).
$
The entire linear stabilizer of $N$ is $j(E_6^{\rm sc})$; see [Conrad, Example 6.4 and equation (6.6)](https://math.stanford.edu/~conrad/papers/redgpZ.pdf#page=38).

A continuous 27-dimensional Galois representation has an $E_6^{\rm sc}$-valued reduction if and only if it preserves one cubic in the $\mathrm{GL}_{27}(k)$-orbit of $N$. A reduction transports $N$, and conversely the identification of the cubic with $N$ conjugates the entire image into its stabilizer. If the invariant cubic space is a line, the conjugacy class of the reduction is unique: a scalar cube root identifies the two transported cubics without altering the conjugation. An invariant line carrying a nontrivial character is not enough.

## Full-rank criterion using only good Frobenius spectra

**Proposition.** Let $k=\overline{\mathbf Q}_\ell$, let $R:G_F\to\mathrm{GL}_{27}(k)$ be continuous and unramified almost everywhere, and write $H$ for its algebraic monodromy group. Suppose the identity component $H^\circ$ has rank six and acts irreducibly. If at almost all places the semisimple Frobenius spectrum is that of an element in $j(E_6^{\rm sc})$, then $H$ is conjugate to $j(E_6^{\rm sc})$. In particular, the unique reduction exists, with no connectedness assumption on the original $H$.

**Proof.** In the diagonal torus the characteristic-polynomial map is the finite quotient by permutations. The image of a maximal torus of $j(E_6^{\rm sc})$ under this quotient is closed. By Chebotarev and continuity every element of $H$ satisfies the corresponding spectral condition. After diagonalization a maximal torus of $H^\circ$ lies in a finite union of permuted copies of that exceptional torus, hence in one copy by irreducibility. Equal rank gives equality of tori and therefore the same formal character. The connected monodromy is reductive by irreducibility and is semisimple because the connected center acts by scalars and the spectral condition imposes determinant one.

All weights of the 27 are multiplicity one and vertices of their weight polytope. The matching irreducible representation of $H^\circ$ is therefore minuscule. The [classification of minuscule weights](https://live.ocw.mit.edu/courses/18-755-lie-groups-and-lie-algebras-ii-spring-2024/mit18_755_s24_lec_full.pdf) in rank six and dimension 27 leaves the minuscule E₆ module and the tensor product of three standards or dual standards of $A_2$. Indeed, nontrivial factor dimensions must divide 27. A minuscule 9 has type $A_8$ and so does not enter in rank six. The remaining multisimple case has three factors of dimension three.

The two formal characters differ: E₆ has 45 unordered zero-sum triples of distinct weights, and the $A_2^3$ tensor product has 36. The latter count is $(3!)^3/3!$, since each of the three projections must use all three weights. For E₆ the determinant model gives three blocks of differences $a_i-b_j,\ b_j-c_k,\ c_k-a_i$; the zero-sum triples are the 18 determinant monomials and the 27 trace monomials. See also [Boxer et al., §4.1](https://arxiv.org/pdf/1805.09777#page=14). [The formal-character comparison is checked in Lean](../../lean/reductive-reciprocity/E6_TRIPLES.md). Thus $H^\circ=j(E_6^{\rm sc})$ after conjugation.

The linear normalizer of this image consists of scalars times the image: the diagram involution exchanges the two inequivalent minuscule modules, so it is not induced by a linear intertwiner on the chosen module; Schur's lemma treats the centralizer. If $ax\in H$ with $x\in H^\circ$, then $aI\in H$. The spectral condition applied to $aI$ forces the semisimple part of some element of $j(E_6^{\rm sc})$ to equal $aI$, hence $aI\in j(E_6^{\rm sc})$. This rules out additional components. Finally the Weyl group is transitive on the 45 triples, so a full-group invariant cubic is determined by its coefficient on any one triple; $N$ spans that invariant line.

This is Galois-side recognition. Conditional on classical GL₂₇ reciprocity it applies to the attached representation of an algebraic cuspidal GL₂₇ transfer satisfying the stated Frobenius and monodromy conditions. It does not supply automorphic descent to split adjoint E₆. Lower-rank and reducible connected monodromy are not covered, and the ordinary 27 does not extend over the diagram action in the outer $L$-group.
