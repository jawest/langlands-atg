# Keep the WD matrices in their original basis

**Implementation note, not compiled.** [The inducing-space proof](https://github.com/jawest/langlands-atg/blob/bfa64278051da0356fa4b245f70baad3c1d086cb/lean/pgl-decorated/PGLDecorated/InducedTwist.lean) now treats both the constituent and the full quotient. For the label step one can avoid changing bases altogether. This is a shorter alternative to §3 of [the general transport argument](PGL-INDUCED-QUOTIENT-TWISTS.md), not a change to the statement there.

## A family operation, independent of an automorphic realization

Fix a real number $s$. On every [pinned WD record](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/RegularWeight/PadicGroups/LocalLanglands/Statement.lean#L22-L53) use
$$
 D_s(V).\rho(w)=\mathrm{nrm}(s,w)\,V.\rho(w),\qquad D_s(V).N=V.N.
$$
There are only four proof fields after the representation and the nilpotent matrix.

1. The scalar is multiplicative since deg is the additive integer coordinate, and the fixed base $q$ is nonzero. Use Complex.cpow_add at this **one** base. The kernel of the new matrix action contains the intersection of the original open kernel and the open degree-zero subgroup. The second projection to the discrete multiplicative integers is continuous by the subtype/product topology. A subgroup containing a neighbourhood of one is open. If the matrix codomain makes the kernel API awkward, translate that intersection by each point of the new kernel: every translate is open, contained in the kernel, and contains its translating point.
2. Nilpotence is the old proof.
3. The relation with monodromy is the old equation multiplied by the common scalar.
4. For semisimplicity rewrite the action on column vectors by linearity in the matrix and apply [Module.End.IsSemisimple_smul at the mathlib pin](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/LinearAlgebra/Semisimple.lean#L209-L216). This is not semisimplicity of the entire WD representation.

The identity matrix now witnesses WD.IsNormTwist. Composition adds exponents by the same power law. The inverse at $-s$ is an equality of records by extensionality on the monoid homomorphism and $N$, then proof irrelevance. In particular this construction is available **before** finding any local representations, for the entire family and all its summands at once.

Use this operation at finite places and the literal quaternion twist at infinity to define $D_s\phi$. The [existing Rec equivalence](https://github.com/jawest/langlands-atg/blob/57b0cf5fde9e22ff8dea404927b952d6639e3c8c/lean/pgl-decorated/PGLDecorated/ArchTwist.lean#L518-L547) accepts precisely these data under its Artin and LLC hypotheses. The older choice-based twistFamAll is still useful for existence, but reversing those choices gives isomorphic finite records, not necessarily equal matrices.

## Why this shortens the label proof

For WD.IsSum keep **the same** maps $j_i$, dimension equation, range proof and $N$ equations. In the Weil equation commute the common scalar past the old block scalar. This works with arbitrary existing individual shifts, including zero. Likewise keep the linear equivalence at infinity; check equivariance of the simultaneously twisted direct sum on the summand inclusions and use direct-sum induction.

In [Fam.Sum through Automorphic](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Functoriality.lean#L28-L39) reuse the ranks, apply $T_s$ to every block and the same quotient, and replace each real exponent $x_i$ by $x_i+s$. Eliminate the rank equality before operating on transported dependent terms. Use the inverse family equality for the converse. There is no need to prove invariance under arbitrary isomorphisms of archimedean parameters for this route.

## Normalization on decorated pairs

For $n\ge1$, $t=(n-1)/2$, $k=n(n-1)/2$, take the following subtypes of pairs $(P,\phi)$ with the same fixed local correspondence data:

* Source: Rep.Rec, TrivCC and the test $u+l/2+t\in\mathbf Z$ for every nonzero old weight space at every embedding.
* Target: Rep.Rec, CentralNormPow with exponent $k$, and the pinned Model.Algebraic.

The map $(P,\phi)\mapsto(T_t P,D_t\phi)$ has an actual inverse at $-t$. Use centralNormPow_twistRep with $nt=k$ and then $n(-t)=-k$; use [the weight equality](PGL-HALF-TWIST-SIGN.md) for the last predicate. For the **direction** check, rank two at $u=-1/2,l=0$ must land at $u'=0$ with central power $+1$. Twisting the wrong way would give $u'=-1$ and power $-1$ but would still pass integrality. The point of literal inverse transport is that no equality of arbitrary chosen representatives is being assumed.

This is the normalization on decorated data, not a claim of a new spectral classification, a Hilbert-space isometry, or full Lean reciprocity. Keep the real exponent scope explicit.