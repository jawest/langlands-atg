# How far can an intersection exceed the common-coordinate field?

**Conditional bound for the alternating parameter.** Use the hypotheses, notation and simultaneous rational rank calculation of [Kernel fields on maximal signed towers](INNER-SPEH-KERNEL-FIELDS.md). We treat $t=-1$ and list length $n=d+1\ge3$. In the [length-three example](INNER-SPEH-SAME-FIELD.md) the two exceptional fields intersect in exactly the field defined by the common coordinates. For the repeated root $-1$ in longer lists even the right *type* of coordinate can occur on both sides. Here is an upper bound that does not assume the compact image is saturated.

Write $K_A,K_S$ for the fields at the exceptional directions $P_A,P_S$, and $K_0$ for the field on their common coordinates. The **defect group** below means $\mathrm{Gal}((K_A\cap K_S)/K_0)$. It measures only the extra finite part. It is not the full Galois group of the intersection over the split field.

## 1. The integral obstruction to taking intersections

Use $d=n-1$ and let $\Lambda$ be the simultaneous compact image of $N=\ker T$ on all coordinates through degree $d$. This is a lattice in the rational direct sum proved in the rank argument cited above.

For $t=-1$ the alternating exceptional list omits
$$
              Z_2,Z_4,\ldots,\qquad u_3,u_5,\ldots
$$
through the given degree. The other exceptional list omits just $Z_d$ for odd $d$, or $u_d$ for even $d$.

Let $M\subseteq\Lambda$ be the kernel of the common coordinate projection. Its elements are supported on the union of the two omitted sets. Write $M_A,M_S$ for the subgroups supported on each omission set separately. The exact defect group is
$$
                         M/(M_A+M_S).
 \tag{2}
$$
In fact the groups fixing the exceptional fields are precisely $M_A,M_S$, and their sum is closed by compactness, so this equality holds integrally.

Wild dihedral averaging separates the scalar and trace-free components of $M$. The only possible defect therefore comes from
$$
 \begin{array}{c|c|c}
 d&\text{Alternating omissions of relevant type}
   &\text{Other omission}\\ \hline
 \text{odd}& Z_2,Z_4,\ldots,Z_{d-1}&Z_d\\
 \text{even}& u_3,u_5,\ldots,u_{d-1}&u_d .
 \end{array}
 \tag{3}
$$

For the trace-free part we may further use the three individual dihedral character idempotents. All four idempotents have denominators dividing eight and preserve the lattice. No integral semisimplicity assertion about the whole Galois group is involved.

## 2. An explicit bound for every degree

Choose $g\in G$ with $\varepsilon(g)=4$ and trivial residual dihedral image. Prescribe trivial action on $\mu_3$ as well as on the residual dihedral field. Their compositum has degree a power of two, hence is linearly disjoint from the pro-three cyclotomic subextension. Thus we may prescribe the principal-unit component to be four.

On a fixed trace-free dihedral axis $i$, sandwich the action of $g$ by its integral character idempotent. This gives an endomorphism of the corresponding part of $M$, triangular in increasing degree, whose degree-$h$ diagonal is
$$
                      a_i(g)\,4^{2h+1}.
$$
Here $a_i(g)$ is the diagonal entry of the rational seed adjoint action on that axis. It is an integral unit, the same for every $h$, because $g$ is residually trivial.

For the scalar idempotent the same formula holds with $a_i(g)=1$.

Denote this triangular operator by $B$. Let $J_d$ be the relevant lower-degree set in (3), and put
$$
 P(B)=\prod_{h\in J_d}\big(B-a_i(g)4^{2h+1}\big).
$$
The triangular filtration shows that $P(B)$ sends the lattice into its pure top-degree subgroup. This statement does not require diagonalizing $B$ over the integers.

To obtain a projector on the defect, use that the top pure subgroup is $B$-stable and that $B$ acts on the quotient by that subgroup with the lower triangular eigenvalues. Equivalently, the two characteristic polynomials
$$
               P(X),\qquad X-a_i(g)4^{2d+1}
$$
give the usual integral resultant bound for the failure of the two rational summands to split.

There is one necessary check here. The lower coordinate subspace in (3) is $B$-stable **inside $M$** because it is the actual kernel of the other exceptional representation. It is not enough merely to know triangularity for the ambient coordinate space. Both omission kernels are $G$-stable, which supplies the needed invariance.

Consequently the defect on that axis is killed by
$$
 3^{b_d},\qquad
 b_d=\sum_{h\in J_d}\big(1+v_3(d-h)\big),
 \tag{4}
$$
by the lifting-the-exponent formula
$$
                      v_3(4^{2(d-h)}-1)=1+v_3(d-h).
$$

The quotient (2) embeds in the quotient of the top projection lattice by its pure top sublattice. Thus it has at most three generators for odd $d$, and at most one for even $d$. In particular
$$
 \boxed{
 \begin{aligned}
 d\text{ odd}:&\quad |\mathrm{defect}|\le 3^{3b_d},\\
 d\text{ even}:&\quad |\mathrm{defect}|\le 3^{b_d}.
 \end{aligned}}
 \tag{5}
$$
This gives exponent dividing three and order at most $27$ at $d=3$, and order at most three at $d=4$.

More explicitly, write any lattice element on this axis as $v_{\rm low}+v_{\rm top}$ over $\mathbf Q_3$. Stability of the rational summands gives $P(B)v=P(a_i(g)4^{2d+1})v_{\rm top}$, an integral pure top vector. Subtract it from the same scalar times $v$ to obtain an integral pure lower vector. The valuation of that scalar is exactly $b_d$, proving annihilation without any integral choice of eigenbasis.

The bound uses no symmetry $x\mapsto-x$, no explicit lattice saturation and no special-correction digits.

