# The strict centralizer modulo scalars: one matrix pencil suffices

**Proof for review; no Lean build claimed.** This replaces the multiplicity-space calculation in [PGL Lemma 3.6](PGL-FULL-CLOSURE.md) if the only conclusion required is triviality of the component group after dividing by scalars. It does not compute the component group before that quotient.

Let $n\ge 1$ and let $\mathcal A$ be **any** collection of complex $n$-by-$n$ matrices. Define
$$
 C=\{g\in\mathrm{SL}_n(\mathbf C): gA=Ag\ \text{for every } A\in\mathcal A\}.
$$
Then $C/\mu_n$ is path connected for the ordinary quotient topology. In particular the complex algebraic quotient is connected. No semisimplicity, invertibility of the members of $\mathcal A$, or finiteness of the collection is needed. For example, one may include both the Weil matrices and a nilpotent monodromy operator.

## First see the geometry

All matrices commuting with $\mathcal A$ form a linear subspace containing the identity. Its invertible locus is a nonempty Zariski open in an affine space and hence irreducible. Its image in projective matrices is exactly the image of $C$: any invertible matrix can be rescaled to determinant one, and two such rescalings differ by an $n$th root of unity. This is the **image of the strict centralizer**, not in general the centralizer of a projectivized parameter.

## Direct proof on the quotient, with no choice of continuous global root

Fix $g\in C$. On the complex line take
$$
 P(z)=I+z(g-I),\qquad d(z)=\det P(z),\qquad U=\{z:d(z)\ne0\}.
$$
The polynomial has value one at both endpoints $0,1$. Its finite zero set cannot disconnect the complex plane. On $U$ send $z$ to the class in $C/\mu_n$ of $cP(z)$ for **any** $c$ with $c^n=d(z)^{-1}$. This is well-defined and gives the required endpoint classes.

To see continuity at $z_0$, fix one such $c_0$ there. On a neighbourhood take
$$
 c(z)=c_0\,\big(d(z_0)/d(z)\big)^{1/n}.
$$
The principal power here is taken near **one**, so is continuous there and satisfies the power identity. This local lift proves continuity of the class map, independently of all pointwise choices. Composing with a path from $0$ to $1$ in $U$ joins the identity class to the class of $g$. The map to the complex points of the algebraic quotient is continuous and surjective, so a decomposition into two nonempty Zariski clopens would contradict path connectedness.

## Lean route at the project pin

1. Work with the subgroup of SL defined by the displayed commutation predicate. Take the inverse image of the **ambient** SL centre under the subgroup inclusion, not the whole centre of the subgroup. Use [SpecialLinearGroup.mem_center_iff](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean#L256).
2. Avoid building a polynomial matrix. For $z\ne0$, $d(z)=z^n\chi_{I-g}(z^{-1})$ by [Matrix.eval_charpoly](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/LinearAlgebra/Matrix/Charpoly/Basic.lean#L137) and determinant scaling. The bad set is contained in the finite set of reciprocals of nonzero roots. Do not delete zero when the characteristic polynomial has a zero root. Apply [Set.Countable.isPathConnected_compl_of_one_lt_rank](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/Analysis/Normed/Module/Connected.lean#L44) over the reals.
3. Pointwise use [Complex.cpow_nat_inv_pow](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/Analysis/SpecialFunctions/Pow/Complex.lean#L140). At each basepoint prove eventual equality **after quotienting** with the local formula, using the scalar ratio of the two normalizations. Apply [Complex.continuousAt_cpow_const](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/Analysis/SpecialFunctions/Pow/Continuity.lean#L85) at one and [QuotientGroup.continuous_mk](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/Topology/Algebra/Group/Quotient.lean#L44). One can formulate the local formula on the entire subtype $U$; only its continuity at the chosen point matters.
4. Conclude by [JoinedIn.map](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/Topology/Connected/PathConnected.lean#L256) or by composing a path in the subtype. This formulation needs no construction of an algebraic group scheme. Record exactly which topological statement is compiled.

## Three ways to get the wrong statement

* **Do not drop the scalar quotient.** For the single Jordan matrix $N=E_{12}$ in dimension two, the strict SL centralizer consists of $aI+bN$ with $a=\pm1$. It has two components. Its quotient by scalars is the additive line.
* **Do not centralize after projectivizing.** In dimension two take $X=\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right)$ and $Z=\mathrm{diag}(\mathrm i,-\mathrm i)$. They anticommute. The simultaneous strict centralizer in SL is just $\{\pm I\}$, but the projective centralizer has four elements. Conjugation must send each of $X,Z$ to itself up to sign by the determinant test. All four sign pairs occur via $I,X,Z,XZ$ and the kernel is scalar. Thus it is a disconnected Klein four group.
* **Do not use the straight real segment.** Even $g=-I$ in rank two meets the singular locus halfway. For a diagonal sign matrix with an even number $m$ of minus signs, $d(z)=(1-2z)^m$. The path $z=t+\mathrm i t(1-t)$ avoids the zero since $|1-2z|^2=(1-2t)^2+4t^2(1-t)^2\ge1/4$. Ranks 2–12, every even $m\le n$, and $t=j/128$ gave 6,063 nonsingular sample points; the straight path fails for all 36 sampled nontrivial sign patterns counted by $(n,m)$. The general result uses path connectedness, not this particular detour.

This addresses the component-group calculation alone. Nothing about packet occurrence or automorphic multiplicity follows from this argument by itself.