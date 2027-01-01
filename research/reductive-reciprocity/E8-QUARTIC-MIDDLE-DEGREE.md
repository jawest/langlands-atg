# The tetrahedral quartic in middle degree: eight terms instead of a whole exterior power

**Conditional reduction.** For the [quartic experiment](E8-QUARTIC-INTEGRAL-DESCENT.md), duality between bottom and top degrees does not automatically give a form on the multiplicity space. Moving to middle degree is not enough either. In the exterior model the full middle pairing is hyperbolic even after taking Klein-four invariants. But eight specific extreme multidegrees contain a deck-invariant line of norm 8, a unit at 3. Projecting onto that line, if it descends arithmetically, would keep the determinant of a single six-dimensional copy. We do not construct that arithmetic projection here.

## The ordinary trace and the size of the problem

Let $L/\mathbf Q$ be a totally imaginary tetrahedral closure, $G=A_4$, $B=V_4$ and $s$ a three-cycle. Use the [deck hypotheses](E8-TETRAHEDRAL-TWO-MOVERS.md) on the pinned multiplicity space $V$ over $L$, in particular $\mathrm{tr}(s\mid V)=z$, the quartic count. Set $Y=V^B$. We do **not** identify $Y$ with the multiplicity space over the cubic resolvent field.

The [relative cohomology calculation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L40275-L40316) gives one bottom line at each complex place, in degree 120, and eight split Cartan generators. For a single selected tuple with finite tests normalized as in the [fixed-level construction](E8-QUARTIC-INTEGRAL-DESCENT.md#2-a-lattice-from-the-arithmetic-space), write the archimedean model as
$$
 H^{720+j}_{\rm sel}=V\otimes\bigwedge^j U,\qquad
 U=\bigoplus_{e\in\mathcal E} U_e,\quad \dim U_e=8.
$$
Here $\mathcal E$ is the set of six complex places. This uses the characteristic-zero Künneth model with transport of the factors; it is not a splitting of integral Betti lattices. The common bottom line has trivial action: each three-cycle permutes two triples in even bottom degree with identity return, and such elements generate $G$.

Complex conjugation has order two. Thus $\mathcal E$ is a transitive six-element $G$-set with stabilizer of order two, isomorphic to the six edges of a tetrahedron. On each triple of places rotated by $s$ transport a basis around the triple. Hence $s$ acts on $U$ by sixteen three-cycles. The ordinary graded trace is
$$
 \sum_j \mathrm{tr}(s\mid H^{720+j}_{\rm sel})t^j
          = z\det(1+ts\mid U)=z(1+t^3)^{16}.
$$
The same trace formula holds on the $B$-invariants: average over $sB$, all of whose elements are three-cycles with the same trace. Thus middle degree 744 gives $12870z$, whereas the alternating trace is zero even when $z>0$. The unprojected middle exterior factor alone has dimension $\binom{48}{24}=32\,247\,603\,683\,100$. In particular the middle trace is automatically divisible by 3. Direct reduction of this trace modulo 3 loses the desired information.

## What a tensor-product pairing loses

For the remainder work in the exterior model over a characteristic-zero field $k$, with its ordinary complementary wedge pairing on $\bigwedge^{24} U$. Assume a $G$-invariant nonsingular symmetric pairing $b$ on $V$ and use its tensor product with the wedge pairing. This is an explicit pairing assumption. The [duality passage](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L40302-L40319) does not by itself identify such a factorization on the pinned Betti piece.

**Claim.** The whole paired space in degree 744 is hyperbolic, as is its $B$-fixed part.

Choose a basis at one place diagonalizing its involution stabilizer and transport it to the other places. The resulting action on the 48 basis vectors is by signed permutations and the total determinant character is trivial, since $A_4$ has no nontrivial sign character. In the wedge basis a 24-subset pairs only with its complement. No group element takes a 24-subset to its complement:

* an odd-order element cannot do so by iteration;
* each involution fixes two opposite edges. Its action on the basis vectors there is diagonal by construction, fixing their indices even when it changes signs.

The orbits of subsets therefore come in distinct complementary pairs. Choose one orbit from each pair. Their span and the span of the remaining orbits are complementary stable isotropic spaces in perfect duality. This persists after tensoring with $V$ and taking $B$-invariants, since averaging identifies the invariants of a dual with the dual of the invariants. In particular this determinant knows only the half-dimension, not the determinant of $b|_Y$.

## A small summand that keeps the determinant

For each vertex $i$ take the three edges through it (the star), and their complement (the opposite triangle). In the exterior product take all eight generators at the three selected places and none elsewhere. In actual cohomological degrees this means three 128s and three 120s. Each prescription gives a line. The four star lines form one orbit, and the four triangle lines another.

Choose a volume on $U$. At one vertex choose a star generator $a_i$ and a complementary triangle generator $b_i$ with wedge pairing one. Each stabilizer has order three and cycles the three factors of each line, with positive graded sign and identity return. Both generators are fixed by that stabilizer. Transport them to the other vertices. Then
$$
      (a_i,b_j)=\delta_{ij},\qquad (a_i,a_j)=(b_i,b_j)=0.
$$
The vector
$$
                 u=\sum_{i=1}^4(a_i+b_i)
$$
is fixed by $G$ and has square 8. This construction also works over $\mathbf Z_3$ for an actual split exterior lattice with transported integral generators and unit volume. No division by the stabilizer order occurs. The orthogonal projector is $x\mapsto (x,u)u/8$.

Project **the exterior factor**, then take $B$-invariants. The result is $Y\otimes ku$ with pairing $8b|_Y$. Projecting the whole tensor product just onto deck invariants would not do this. When $\dim Y=6$, the determinant changes by $8^6$, a square. More generally any nonzero scalar normalization has the same square class in this dimension. Thus under the rational column comparisons of [the discriminant criterion](E8-QUARTIC-DISCRIMINANT.md), at $(d,x)=(15,3)$ a nonsquare determinant on this selected copy forces $z=3$.

## The missing comparison

The star and triangle sums separately have square zero. The group action supplies no preferred ratio between them: rescaling $a_i$ by $c$ and $b_i$ by $c^{-1}$ preserves it and the pairing. Over a field where both sums and their pairing are defined separately this freedom is harmless; either generator can be rescaled to make the cross pairing one. The issue is whether the **multiplicity factor can be held fixed** in such an identification over the coefficient field.

For instance, after tensoring with a rational space $Y$ the two isotropic summands can be given just as $Y$ and $Y^\vee$. A graph between them needs an identification $Y\to Y^\vee$. Choosing this map at will would put an arbitrary form into the calculation. The proposed projector needs rational compatibility with the actual periods, not just a hyperbolic splitting or an isomorphism after extending scalars to the complex numbers. This is exactly what must be checked before using the eight-term test. No automorphic determinant or new multiplicity is inferred from this calculation.
