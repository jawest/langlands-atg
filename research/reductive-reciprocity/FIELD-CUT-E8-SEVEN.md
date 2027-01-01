# Seven letters in split E₈: exclude the last exceptional Levi by its missing prime

**Research draft.** The dimension argument in [Native nonabelian images](FIELD-CUT-E8-NATIVE-ODD.md) stops at six letters: for seven, the quadratic character occurs twice and the centralizing Levi can have rank six. But an $E_6$ Weyl group has no factor 7. An order-seven action on the regular Cartan survives adjoint comparison and rules it out. This matters even when the compared realization has not been conjugated into our chosen coordinates.

Here is a candidate seventh row: over $F=\mathbf Q(\sqrt{-103664859})$ there are regular elliptic compact Weil maps with finite-unramified **Weyl projection** $S_7$, symmetry group of order four and strict rigidity under pointwise comparison. The maps can be marked so as not to descend to $\mathbf Q$. On the comparison, arithmetic-source and packet assumptions of [the preceding note, §5](FIELD-CUT-E8-NATIVE-ODD.md#5-conditional-spectral-conclusion-using-xxii-alone), the pinned discrete count is one. That last claim is conditional on the specified XXII manuscript, **not** a verification of it. These images are virtually toral.

## 1. The field and the lift

Take
$$
 f=X^7-8X^5+19X^3-12X-1,\qquad D=34554953.
$$
The discriminant is the prime $D$, and $f$ is irreducible modulo two. The signs at the following numerators over ten alternate, starting negative:
$$
             -20,-19,-18,-9,0,11,17,21 .
$$
Thus the splitting field $R$ is totally real. Inertia at the sole ramified prime is a transposition. Its conjugates generate the Galois group by Minkowski, hence the group is $S_7$ by transitivity. The squarefree discriminant also ensures that this inertia computation is unaffected by an order index. Since $D\equiv1\bmod4$ and $3\nmid D$, the graph-of-sign argument applies: $M=R(\sqrt{-3})$ is unramified at all finite places over $F=\mathbf Q(\sqrt{-3D})$ with group $S_7$. Both nontrivial absolute inertia groups map injectively to the quadratic quotient defining $F$.

Use the same $E_8$ lattice $\Lambda$, $T=\mathbf R^8/\Lambda$ and regular vector $v=(2,4,8,16,32,64,128,256)$. On the seven-dimensional defining space of the $A_6$ subgroup take **the permutation matrix multiplied by its sign**. This has determinant one because seven is odd. It is real, so multiplication on odd elements by the compact Chevalley representative in the preceding note gives a section whose Weyl action on all eight coordinates is total sign times permutation of the first seven. The eighth coordinate is not permuted.

Use the single-place CM character and the induced cocycle of §2 of that note. The connected image has Lie algebra the span of the orbit of $v$, namely the six-dimensional sum-zero space on the first seven letters, and one line in
$$
                   X=\{(x,x,x,x,x,x,x,y)\}.
$$
The action on that plane is the sign character $\chi$ of $\mathbf Q(\sqrt D,\sqrt{-3})/F$. The connected image contains a regular direction, so its centralizer is $T$. The full fixed Lie algebra is zero. For the optional single-sided finite marker in §3 of that note, **replace** $e_7-e_8$ by the primitive root $(1,\ldots,1)/2$ in $X$. The former is no longer a sign direction. Pick a rational prime split completely in the normal closure of the biquadratic field with square roots of a set of unit generators adjoined. A quadratic residue character at one prime kills the units there and extends to a ray class character, possibly of higher order. Its induced cocycle in this primitive direction introduces order-two inertia over only one of the two conjugate primes of $F$. It leaves the connected image and Weyl projection unchanged. The resulting inertia asymmetry excludes descent, including for the exterior by the Hecke-character comparison of §3 there.

## 2. Symmetry and strict rigidity

A point of $T$ fixed by the alternating group has its first seven coordinates equal modulo integers: apply a three-cycle and note that the difference has zero coordinates and so cannot be half-integral in $\Lambda$. Adjust these seven by integers, correcting parity on the eighth. Thus $T^{A_7}$ is exactly the image of $X$, a two-torus. An odd permutation inverts it. Hence $T^{S_7}$ has order four.

In this example $H^1(S_7,T)=0$ without any three-cycle centralizer test. First restrict to the $S_6$ fixing letter seven. The integral retraction via $e_i+e_7$ and $e_i+e_8$ for $1\le i\le6$ from §4 of the preceding note splits the lattice into a signed permutation block and two sign summands. For a sign circle on $S_j$ with $j\ge5$, a cocycle vanishes on the perfect $A_j$ and descends to a coboundary on the quotient of order two, since doubling on a circle is onto. Shapiro applies to the permutation block with stabilizer $S_5$. Thus restriction is zero and corestriction kills the original class by seven.

On the other hand multiplication by two in each direction defines equivariant maps between $T$ and the signed permutation torus $\mathbf R^8/\mathbf Z^8$, since twice either lattice lies in the other. Their composite is multiplication by four. The latter torus has vanishing first cohomology by the same argument, now with $S_6$ and $S_7$. Thus four kills the class as well. This proves vanishing. After aligning the connected torus of two pointwise conjugate compact maps, their discrepancy descends to this cohomology group by the regularity argument in §4 there. For arbitrary competitors starting just from a cofinite exterior we retain [the marked pointwise comparison][fin].

## 3. What a compared realization cannot change

Consider a simple exceptional ideal of rank $r$ in a symmetry insertion, including the identity insertion. As in [XXII, lines 120573–120604][ideals], the ideal is stable: there is at most one exceptional factor. It has type $E_r$ by the torus root description. Its Cartan $\mathfrak t_r$ is a Weyl-stable summand **for this image**, not necessarily for the ambient Weyl group. Indeed each symmetry lies in $T$; its centralizer has full rank, and the center and simple Cartans decompose the original Cartan orthogonally. The complementary dimension $8-r$ is at most two. The irreducible six-dimensional signed standard summand therefore lies entirely in $\mathfrak t_r$. A seven-cycle acts with order seven there. In particular the original ideal cannot be $E_6$, since
$$
               |\mathrm{Aut}(\mathrm{Roots}(E_6))|=2\cdot51840
$$
is prime to seven.

The connected image in the ideal is toral with regular direction: no root of that ideal vanishes on the projection of $v$. Its fixed subspace in the adjoint is therefore exactly $\mathfrak t_r$. The full action on that Cartan has $r-6$ copies of the quadratic character and one six-dimensional signed standard summand. Every sign eigenvector lies there, since the connected image acts trivially on it.

Now retain the [derived adjoint comparison][flat] for **every** realization in the universal model, not just equality of the dimensions of the sign spaces. The equivalent linear adjoint actions have conjugate compact closures in the linear group. The fixed subspace of the identity component is carried to the corresponding fixed subspace, with its full component action. In the new realization the identity component is again a torus of inner automorphisms, since it is a torus in the linear image and diagram actions are finite. Its fixed Lie algebra contains a Cartan and has dimension $r$, so equals a Cartan. In particular a seven-cycle still acts with order seven on this Cartan. This conclusion does not require the linear intertwiner to respect brackets.

For the compared sign space $X'$ of dimension $r-6$ the centralizer has derived rank at most six. If it has an exceptional factor, that factor must be $E_6$ and the remaining central space has dimension exactly $r-6$, hence equals $X'$. The seven-cycle acts trivially on $X'$ and preserves the derived Cartan of this Levi, acting there by a root automorphism. This is impossible by the displayed order. Thus every contributing centralizer has only classical factors. **This is the extra step beyond the rank estimate.** In the original eight coordinates the centralizer of $X$ visibly has just the $A_6$ roots; checking only those coordinates would not by itself establish the assertion for every realization.

## 4. Precise conditional consequence

Use the same [fixed source][mark], [pointwise comparison][fin], [universal weight ratio][ratio], [quadratic descent][desc], [whole-tuple mass calculation][count] and [classical unit weights][unit] as in the preceding note. Here the two possible exceptional ranks are seven and eight, so the quadratic multiplicity $r-6$ is positive. Section 3 gives classical centralizers in every term on the realization side of the mass calculation. The smaller weights are therefore one, giving the whole-tuple mass equal to the strict reciprocal mass in the universal model. The exceptional-product formula makes every insertion weight one. Pointwise recovery and §2 give one strict class. The [pinned formula][pin] then gives $(1+1+1+1)/4=1$. This does not claim uniqueness for all enhancements, a global period, or occurrence for arbitrary non-Weil parameters.

## Finite checks

~~~python
import sympy as s
from math import isqrt
x = s.Symbol('x')
f = x**7 - 8*x**5 + 19*x**3 - 12*x - 1
D = 34554953
assert s.discriminant(f, x) == D and D % 4 == 1 and D % 3
assert all(D % j for j in range(2, isqrt(D)+1))
assert s.Poly(f, x, modulus=2).is_irreducible
v = [-20,-19,-18,-9,0,11,17,21]
assert all((-1)**j * f.subs(x, s.Rational(t,10)) < 0 for j,t in enumerate(v))
assert (2*51840) % 7
~~~

[mark]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L528-L575
[fin]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L707-L751
[ratio]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118882-L118978
[flat]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119294-L119334
[desc]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147669-L147691
[count]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119357-L119428
[unit]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L122603-L122614
[ideals]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L120573-L120604
[pin]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121748-L121809
