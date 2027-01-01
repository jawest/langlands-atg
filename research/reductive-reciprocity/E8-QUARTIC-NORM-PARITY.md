# At fifteen copies, the fixed plane has no rational unit vector at 3

**An elementary refinement of the [order-three test, Theorem 1](E8-TETRAHEDRAL-BEYOND-FIFTEEN.md#2-one-further-period).** There is a test which needs neither exact agreement of two mixed evaluations nor an integral lattice on the entire multiplicity space. It concerns the **square class of one period norm**. The arithmetic production of such a period remains open.

Use the notation and assumptions of the linked note, including the joint deck action and its compatible Gram data. Thus $z$ is the pinned count over the primitive quartic, $d$ the count over its normal closure, $G=A_4$, $w$ the Whittaker vector and $v_1,v_2,v_3$ the three sextic columns.

## The test

Suppose there is a nonzero $G$-fixed vector $u$. Put
$$
 A=\langle w,u\rangle,\qquad D=\langle v_1,u\rangle,\qquad n=\langle u,u\rangle .
$$
All three column evaluations agree by invariance. If $A,D$ are rational and $n$ is rational of **even** 3-adic valuation, then
$$
                           z>0\quad\text{or}\quad d\ge21 .
$$
In particular, any fixed vector of norm one with rational mixed evaluations works. They need not coincide, be integral or be nonzero. A common phase may be removed first.

**Proof.** The only remaining case below 21 with $z=0$ is $d=15$. Then $w$ and $s=v_1+v_2+v_3$ span the fixed plane, with Gram matrix
$$
     \begin{pmatrix}15&9\\9&15\end{pmatrix}
       =3\begin{pmatrix}5&3\\3&5\end{pmatrix}.
$$
Its determinant is 144. The evaluation coordinates $(A,3D)$ determine the vector. Since the Gram matrix and these coordinates are real, the coefficients of $u$ in this basis are real also. Inverting gives
$$
              48 n=5A^2-6A(3D)+5(3D)^2 .
$$
If both coordinates vanish, then $u=0$. Otherwise divide both by $3^m$ for $m=\min(v_3(A),v_3(3D))$, taking the valuation of zero as infinite. The right side after removing $3^{2m}$ reduces to $2(X^2+Y^2)$ on a nonzero pair over $\mathbf F_3$. This is never zero. Consequently
$$
                         v_3(n)=2m-1,
$$
which is odd. This proves the test.

## What would actually suffice

When $A\ne0$, the invariant formulation uses just the two **normalized** scalars
$$
                  t=D/A,\qquad c=n/|A|^2 .
$$
These are unchanged by any nonzero complex rescaling of $u$. It suffices that $t$ be rational and that $c$ be rational of even 3-adic valuation. Indeed apply the proof to $u/A$, using the convention linear in the second argument. At fifteen with absence one would have
$$
               48c=5-18t+45t^2,\qquad
               v_3(c)=2\min(0,1+v_3(t))-1 .
$$
In particular, for $t$ integral at 3 the squared norm after normalization has valuation exactly **−1**. Even a lower bound of zero for this valuation would suffice to exclude fifteen. The same contradiction for an integral normalized norm also follows if $t$ is integral in a conjugation-stable valuation ring: in the Hermitian formula the right side after multiplying by 48 reduces to 5.

A more geometric way to use the parity version would be a rational quadratic space of periods with the given pairings and a nonzero fixed vector whose squared norm has even valuation. One need not prove that every period is integral or identify the entire cohomology lattice. In the real-coefficient calculation one can also work in a number field embedded in $\mathbf R$ at the comparison and having **odd ramification index and odd residue degree** at a chosen place above 3. The same argument works because $-1$ stays nonsquare in the residue field and the valuation of 48 is odd.

## Failure modes and controls

* **Complex normalization alone is empty.** Dividing $w$ by $\sqrt{15}$ gives a unit vector but its mixed evaluations are not rational. Its normalized norm is $1/15$, not a unit at 3. No arbitrary change of basis can impose the required arithmetic on the pairings.
* **The rational form matters.** Over a ramified field containing $\sqrt3$, $w/\sqrt3$ has squared norm 5. Over a field with even residue degree the reduction of $X^2+Y^2$ can be isotropic. The parity statement is not a statement about an arbitrary Hermitian lattice.
* **The old boundary survives.** For $t=1$ the forced value is $c=2/3$, of valuation −1. At dimension 21 the [coherent abstract example](E8-TETRAHEDRAL-BEYOND-FIFTEEN.md#4-exact-path-agreement-still-permits-absence) has a fixed unit vector $e$ with $A=D=1$ and $z=0$. This test alone cannot imply occurrence without a new bound or another argument.

The remaining question is whether an arithmetically defined period has such normalized data. In particular a rational structure on the representation alone does not imply rationality of period ratios. If checking a candidate, first project to the fixed space and recompute its norm **after** projection. Projecting a unit vector need not preserve its norm.