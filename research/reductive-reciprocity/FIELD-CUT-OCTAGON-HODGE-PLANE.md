# One line gives six, one plane gives eight

Here is a sharpening of the [filtered octagon comparison](FIELD-CUT-OCTAGON-HODGE-FLAG.md). It uses only the two largest adjoint Hodge weights. At a single graph branch, among the eight restrictions we get:

| Dyadic data, compared under a single $E_8$ conjugation | Classes |
|---|---:|
| Weil–Deligne (even with Hodge type given separately) | 5 |
| Weil–Deligne and the top Hodge line | 6 |
| Weil–Deligne and the top Hodge **plane alone** | 8 |

In the third row the line inside the plane is **not** marked. Thus in this example an incident two-dimensional subspace, rather than an entire Borel flag in a 248-dimensional representation, already restores the distinction between all the maps. A graph branch occurs, for example, at the unique dyadic place over $K(\sqrt\alpha)$ in the linked note. The comparison is of actual subspaces on the same crystalline fibre as the Weil action, not merely a list of weights.

## Setup

Use the [lattice and cocycle convention](FIELD-CUT-STRICT-EIGHT-REFEREE.md) and the toral trivialization in the filtered comparison. We work in characteristic zero over algebraically closed coefficients. A graph branch has commuting Weil generators $X,Y$ acting on the common Cartan by the cycle $P$ and inversion $s$, respectively. Twists in the torus preserve this action. A fixed choice of labelled embedding gives the Hodge direction $(2,4,\ldots,256)$ up to scaling, cyclic shift and sign. We can arrange this direction as written. The top two roots are
$$
       \beta=e_8+e_7,\qquad \gamma=e_8+e_6 .
$$
Indeed they have values 384 and 320 before scaling, the next has 288, and half-roots have value at most 255. Write $\mathfrak g_\delta$ for a root line. The marks are $\mathfrak g_\beta$ and $\mathfrak g_\beta\oplus\mathfrak g_\gamma$, respectively.

Any conjugator respecting a mark must preserve all its translates under $P$ and their opposites: apply the intertwining identity to powers of $X$ and then $Y$. These are the same translated subspaces for source and target, since the representatives differ only by torus elements.

## Two dimensions suffice

From opposite subspaces $U,U^-$ of the marked kind form
$$
                  \sum_i [u_i,u_i^-]
$$
using bases dual for the Killing form. This is basis independent, so the conjugator fixes the sum. For the plane it is a common nonzero multiple of the Cartan vector corresponding to $\beta+\gamma=2e_8+e_7+e_6$. Its eight cyclic shifts span the Cartan: the circulant polynomial $2+x+x^2$ has no unit-circle root (equality in the triangle inequality would require $x=x^2=-1$). The conjugator thus centralizes the Cartan pointwise and is toral. Within each pair this is impossible: a toral conjugator would trivialize the invisible class on the full Weyl quotient. Different pairs were already distinct on a graph branch by the [adjoint calculation](https://github.com/jawest/langlands-atg/blob/3b24677a07b82de09142203843926370e8ca3ce1/research/reductive-reciprocity/E8-OCTAGON-BASE-CHANGE-REFEREE.md).

## One dimension leaves a rank-one ambiguity

The shifts of $\beta$ instead span the hyperplane orthogonal to
$$
                    u=(1,-1,1,-1,1,-1,1,-1)/2 .
$$
Only the roots $\pm u$ are perpendicular to this hyperplane. Its pointwise centralizer is $T G_u$, where $G_u$ is the root $\mathrm{SL}_2$ (centralize the corresponding subtorus). Conversely this group preserves the top line, since $\beta\pm u$ are not roots.

We may take the difference of the two partners to be $X\mapsto z_u X$, $Y\mapsto Y$, with $z_u=u^\vee(-1)$ the nonidentity central element of $G_u$. Indeed $u/2$ in additive torus coordinates represents bit $001$: the pairings of $u$ with the three invariant test vectors $r,u,2e_1$ are $0,2,1$. Changing the representative by a toral coboundary preserves both marks.

On $G_u$, both generator actions are inner and invert the diagonal torus, since $Pu=su=-u$. Represent them by antidiagonal matrices $x,y$ in $\mathrm{SL}_2$. They commute modulo the centre, so either $xy=-yx$ or $xy=yx$.

* In the first case $y$ is the desired conjugator: it is fixed under $Y$, and $X$ takes it to $z_u y$. It preserves the top line.
* In the second case $x=\pm y$ (commuting antidiagonal determinant-one matrices). Thus the two actions agree on $G_u$. Suppose a conjugator exists and write it as $t h$ with $t\in T$ and $h\in G_u$. The equations for $X,Y$ imply that $X(h)h^{-1}=Y(h)h^{-1}$ belongs to $T\cap G_u$, where $X(h)$ denotes conjugation by $X$. Pick $d\in T\cap G_u$ whose inverse square is this common value. Both actions invert $d$, so replacing $h$ by $d$ gives a toral conjugator, a contradiction.

The test for the two cases is the sign of $XY$ on $\mathfrak g_u$: positive in the commuting case and negative in the anticommuting one, since $x^2=y^2=-I$. Changing the exterior bit $b$ flips precisely this sign by the pairing with $u$; the other two bits do not affect it. Hence exactly two of the four pairs merge with the line marked. The other two remain distinct. This gives six.

For a full-product branch all eight are already separated unmarked; for a proper Weyl projection the toral conjugator within each pair preserves every mark. These conclusions do not require or imply any automorphic multiplicity statement.
