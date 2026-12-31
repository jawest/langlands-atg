# PGL restricted products: the inverse matrix supplies the idèle

**Proof design for G-RP, not a Lean build.** The starting point is the [scalar quotient module](https://github.com/jawest/langlands-atg/blob/7fdfa0677716620882c3e70b1ae8b5df3bedf16a/lean/pgl-decorated/PGLDecorated/ScalarQuotient.lean). The target is an independently defined restricted product, not another name for the adelic quotient. No change of dependencies is required for the mathematical argument.

## 1. The elementary quotient lemma

For surjective group homomorphisms $q_v:G_v\to Q_v$ and subgroups $U_v\le G_v$, the coordinate map
$$
              \prod\nolimits'_v(G_v,U_v)
              \longrightarrow
              \prod\nolimits'_v(Q_v,q_v(U_v))
$$
is onto. For **each** $y_v$ choose $x_v$ with $q_v(x_v)=y_v$ and the additional implication $y_v\in q_v(U_v)\Rightarrow x_v\in U_v$. Then the lifts already form a restricted family. One need not choose a common finite exceptional set first, or any homomorphic section. The kernel consists of the families in the coordinate kernels satisfying the original restriction.

If $U_v$ are open and $q_v$ continuous and open, the map is continuous and open. For openness take basic boxes: the image is the product of their images, by the same simultaneous choice. For continuity, at a lift of a point in a basic box enlarge the finite exceptional set to include all its nonintegral coordinates. At the remaining places use $U_v$ and at the exceptional places use the local preimages. This argument does **not** assert $q_v^{-1}(q_v U_v)=U_v$.

## 2. One evaluation map suffices

For a number field $F$ and $n>0$, take $G_v=\mathrm{GL}_n(F_v)$, $Q_v=G_v/F_v^\times$. At finite places use
$$
 U_v=\{g:\text{all entries of both }g\text{ and }g^{-1}\text{ belong to }\mathcal O_v\}.
$$
This is the image of $\mathrm{GL}_n(\mathcal O_v)$: in the reverse direction package the two integral matrices as inverse matrices over the subring by injectivity. At infinity impose no restriction. One can keep the archimedean product separate, as in the pinned adèle ring.

Map the existing adelic GL group to the restricted product of the $Q_v$ by evaluation on entries followed by $q_v$. The finitely many entries of the matrix **and its inverse** are integral simultaneously away from finitely many finite places. Hence the map lands in the required group. For surjectivity choose lifts as in §1, then assemble the matrices and their inverses entry by entry into two adelic matrices. Evaluate each product in every completion; the inverse identities follow by extensionality.

**The short kernel proof.** Fix one diagonal index $i$ using $n>0$. If every local class is trivial, take the two adèles
$$
                    a=g_{ii},\qquad b=(g^{-1})_{ii}.
$$
At each place the two matrices are inverse scalar matrices, so $ab=ba=1$ by componentwise equality. These two entries directly define a unit of the adèle ring, and $g=aI$ by the same extensionality. There is no need to choose local scalars and prove a second restricted-product theorem for them. Conversely every idèle scalar is visibly in the kernel. Thus the first isomorphism theorem gives
$$
 \mathrm{PGLAd}(F,n)\ \simeq\
 \prod_{v\mid\infty} Q_v\ \times\!
 \prod\nolimits'_{v\nmid\infty}(Q_v,q_v(U_v)).
$$
The explicit diagonal entry also proves compatibility with the scalar homomorphism already used in the function module. Check the image of a local inclusion by evaluation: its specified component is the given class and all others are one. Check rational matrices by the coordinate algebra maps.

## 3. Topology and the remaining dictionary

Use the units topology on GL over the adèles: embed by **both** the matrix and its inverse into two matrix spaces. Under this embedding the product of all the finite $U_v$ and the unrestricted infinite group is open, by the open integral adèles and finitely many entry conditions. On this subgroup the finite coordinates have the ordinary product topology: integral adèles have the product topology on their valuation rings, and one interchanges only finitely many entry indices with the place indices. This agrees with the topology on the corresponding open subgroup of the restricted GL product. Translate to get a homeomorphism on GL, then use §1 and the quotient topology. Do not replace the units topology by the subspace topology on just the entries over the adèle ring.

This identifies a group and its topology. If the target is stated using scheme-valued points, separately identify the scalar quotient with $\mathrm{PGL}_n$ over each field and valuation ring: a projective matrix has a representative because invertible modules over a local ring are free. Equivalently use the scalar torsor and vanishing of the Picard group. No claim about intrinsic smoothness, centre-finiteness, arbitrary automorphic subquotients or the integrated reciprocity theorem follows from the group comparison alone.

## 4. Source map at mathlib d13f23b

* [Adèle ring as infinite times finite](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/NumberTheory/NumberField/AdeleRing.lean#L46-L68) and [finite restricted product with cofinite integrality](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/RingTheory/DedekindDomain/FiniteAdeleRing.lean#L94-L116). For each of the two matrices intersect the entry conditions over the finite index type.
* [RestrictedProduct.mapAlongMonoidHom](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/Topology/Algebra/RestrictedProduct/Basic.lean#L410-L442) with identity reindexing packages §1. If minimizing intermediate definitions, build the single map in §2 instead.
* [RestrictedProduct.unitsEquiv](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/Topology/Algebra/RestrictedProduct/Units.lean#L68-L95) supplies the optional units dictionary; it is a multiplicative equivalence, not by itself a homeomorphism.
* [Open embedding of integral families](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/Topology/Algebra/RestrictedProduct/TopologicalSpace.lean#L368-L397), [continuity of coordinate maps](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/Topology/Algebra/RestrictedProduct/TopologicalSpace.lean#L644-L658) and [openness of the quotient map](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/Topology/Algebra/Group/Quotient.lean#L52).

**Regression tests.** Rank one gives a trivial target. A scalar with nonunit integral coordinates at infinitely many places has integral entries but no adelic inverse. At one finite place a uniformizer times the identity is not in $U_v$ yet maps to the distinguished subgroup. These last two tests detect different errors.