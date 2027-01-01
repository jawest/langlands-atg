# Eight letters in split E₈: reversing one coordinate removes the residual E₇

**Conditional proposal for review.** The natural eight-letter extension of [the seven-letter construction](FIELD-CUT-E8-SEVEN.md) leaves a genuine exceptional centralizer. Change the embedding of the permutation roots by reversing **just one** coordinate. This is not a Weyl change of basis in $E_8$. With this choice the sign centralizer has derived type $A_7$ rather than $E_7$. The only nonidentity insertion has type $D_8$.

We construct native elliptic Weil maps over $\mathbf Q(\sqrt{-7688814783})$ with connected image closure a full maximal torus and unramified Weyl quotient $S_8$. For the reversed choice the strict pointwise class is unique. With the marked recovery, spectral and descent hypotheses of [the signed-symmetric audit, §§4–6](FIELD-CUT-E8-NATIVE-AUDIT.md), the pinned tensor has discrete multiplicity one. This is a virtually abelian family, not a proof of general transfer over this field.

## 1. A field and a normalizer section

Let
$$
 f=X^8-8X^6+19X^4+X^3-14X^2-X+1,\qquad
 D=2562938261=13\cdot367\cdot537191.
$$
The discriminant is $D$, squarefree and prime to six. The polynomial is irreducible modulo two and has eight real roots (certificate below). As in [Native nonabelian images, §§1–3](FIELD-CUT-E8-NATIVE-ODD.md), the splitting field $R$ is totally real with Galois group $S_8$: the transpositions coming from finite inertia generate by Minkowski, and transitivity forces the full symmetric group. Set $F=\mathbf Q(\sqrt{-3D})$ and $M=R(\sqrt{-3})$. The quadratic sign field of $R$ is $\mathbf Q(\sqrt D)$. Thus $M/F$ is the graph of sign in $S_8\times C_2$, unramified at all finite places since the inertia groups over $\mathbf Q$ at $3$ and at divisors of $D$ each inject into the quadratic quotient.

Write $f_i=e_i$ for $i<8$ and $f_8=-e_8$, where $e_i$ are the standard orthonormal coordinates of the usual $E_8$ model. Set $s=\sum f_i$. The action permutes the $f_i$ and multiplies them all by the sign. Each transposition of the $f_i$ is reflection in a root $f_i-f_j$. Total inversion also belongs to the Weyl group. The reflection subgroup integrates on the compact side via the root homomorphism $\mathrm{SU}(8)\to U$ to compact $E_8$: the differences form a closed $A_7$ subsystem, and one integrates from its simply connected group.

There is no spare coordinate to correct a determinant. Instead let $c$ represent total inversion, with $c^2=1$, acting by complex conjugation on this $\mathrm{SU}(8)$ image. Indeed the Chevalley involution is inner in $E_8$, its representative squares into the trivial center, and the phases on the seven simple root lines can be adjusted simultaneously by a torus element. This adjustment preserves the square since the torus is inverted. For $g\in S_8$ write $b(g)=0,1$ for parity, $P_g$ for its permutation matrix, and choose $z\in S^1$ with $z^8=-1$. Then
$$
                         g\longmapsto [z^{b(g)}P_g]\,c^{b(g)}
$$
is a section over this Weyl subgroup, brackets denoting the root homomorphism. The inside matrix has determinant one. The two phases **cancel** in an odd-odd product because the first opposition conjugates the second phase.

Take the orbit of $v=\sum_{j=1}^8 2^j f_j$. Its entries are distinct in absolute value and the largest exceeds the sum of the others, so it is regular. It spans the full space under this action: both its constant and standard projections in the $f$-coordinates are nonzero. Use the induced single-infinity character construction of the linked note §2 with this $v$ and section. It produces the full connected torus, not just a regular subcircle. For non-descent add the asymmetric marker of §3 in direction $s$ from the biquadratic sign field $J=\mathbf Q(\sqrt D,\sqrt{-3})$. The direction is primitive since $s/2$ is not in the lattice. At a rational prime split completely in the normal closure of $J$ with square roots of its unit generators adjoined, the residue quadratic character at just one prime of $J$ kills the units and extends via the ray class group. The induced marker ramifies at one of the two conjugate primes of $F$ and not the other. This does not change the Weyl quotient. As in the preceding audit, restriction of adjoint traces to $W_M$ and Hecke uniqueness detect this asymmetry even at the exterior.

## 2. One sign circle and no residual cocycle

In $f$-coordinates the lattice $\Lambda$ consists of integral vectors of even sum and half-integral vectors whose **integer parts after subtracting the all-halves vector** have odd sum. Hence summing coordinates gives a surjection onto $\mathbf Z$, with kernel the integral sum-zero lattice $L$. Indeed a half-integral sum is odd, and integer sums include two. The alternating subgroup $A_8$ acts by ordinary permutations. For $T=\mathbf R^8/\Lambda$ the fixed subgroup $T^{A_8}$ is exactly the circle in direction $s$. To see this, subtract the image by a three-cycle. The difference has zero entries so is integral, hence the coordinates are equal modulo integers. If the integral offsets sum to an odd number, subtract an extra half from the common coordinate, so the offsets are in the half-integral coset of $\Lambda$. No second component survives. Odd elements invert the circle, so $T^{S_8}=\{0,s/2\}$. This proves ellipticity and gives the entire symmetry group since the connected torus is full.

Moreover $H^1(S_8,T)=0$. For the alternating subgroup,
$$
 H^1(A_8,T)=H^2(A_8,\Lambda)=0.
$$
The first equality follows by averaging on the real vector space. For the second use
$$
 0\to L\to\mathbf Z^8\to\mathbf Z\to0,\qquad
 0\to L\to\Lambda\to\mathbf Z\to0 .
$$
Here the maps to $\mathbf Z$ are sums. The first sequence gives $H^2(A_8,L)=0$ since $H^1(A_8,\mathbf Z)=0$ and Shapiro gives $H^2(A_8,\mathbf Z^8)=H^2(A_7,\mathbf Z)=0$. The second gives the claim since $H^2(A_8,\mathbf Z)=0$. These vanishings use perfectness and $H^2(G,\mathbf Z)=\mathrm{Hom}(G,\mathbf Q/\mathbf Z)$ for finite $G$. Inflation-restriction finishes since $H^1(C_2,T^{A_8})=0$ by surjectivity of doubling on a circle with inversion.

Thus pointwise conjugacy forces one strict class: use the graph of the joint compact closure, align a dense generator of the connected torus, and observe that the remaining discrepancy is a torus cocycle on $S_8$. For the bounded Weil exterior use [the cofinite recovery argument](FIELD-CUT-E8-NATIVE-AUDIT.md#4-two-different-recovery-statements); for the marked arithmetic index retain XXII's pointwise recovery separately.

## 3. Comparing the two embeddings

The only roots orthogonal to $s$ are the 56 differences. Indeed a half-root perpendicular to it would have four minus signs in $f$-coordinates, hence odd minus parity in the original coordinates. Conversely with no coordinate reversed the sign line kills 70 additional half-roots, giving the 126 roots of $E_7$. Both constructions have a sign eigenspace of dimension one. The difference is invisible in that dimension.

The nontrivial symmetry $s/2$ is congruent to $e_8$ modulo $\Lambda$ in the original basis. Thus its fixed roots are precisely the 112 integral roots, of type $D_8$. In contrast the unreversed all-halves vector itself belongs to $\Lambda$; the preceding symmetry and cohomology argument must not simply be copied to that case.

For the identity insertion take the universal model of the [XXII weight ratio][ratio]. Use [pointwise comparison][fin] for the projections of all the compared lifts to adjoint $E_8$ on the common marked source. The original connected image is the full maximal torus. The graph argument aligns every other projection on this torus, and conjugation on it is then identical. Consequently the full quadratic eigenspace is the same sign line and every **contributing** Levi has derived type $A_7$. This uses group-level comparison, not just an isomorphism of abstract Cartan representations. By [quadratic character-space descent][desc] and [the arithmetic count][count], the whole-tuple mass is the reciprocal mass because [the smaller weights][unit] are one. The nonidentity insertion has weight one directly by [the exceptional product][ideals]. With the [pinned formula][pin] this gives $(1+1)/2=1$. For positivity alone the classical insertion and the nonnegative pinned formula suffice. These are conditional manuscript deductions; neither statement is asserted for general non-toral positions.

## Exact finite checks

~~~python
import sympy as sp
from itertools import combinations, product
x = sp.Symbol("x")
f = x**8-8*x**6+19*x**4+x**3-14*x**2-x+1
D = 2562938261
assert sp.discriminant(f,x) == D == 13*367*537191
assert all(sp.isprime(p) for p in (13,367,537191))
assert sp.Poly(f,x,modulus=2).is_irreducible
for j,a in enumerate([-36,-21,-13,-11,-3,3,11,17,21]):
    assert (-1)**j*f.subs(x,sp.Rational(a,10)) > 0
roots = [v for v in product((-1,1),repeat=8) if sum(v)%4==0]
for i,j in combinations(range(8),2):
    for a,b in product((-2,2),repeat=2):
        v=[0]*8
        v[i],v[j]=a,b
        roots.append(v)
for sign,count in [(1,126),(-1,56)]:
    assert sum(sum(v[:7])+sign*v[7]==0 for v in roots)==count
assert sum(v[7]%2==0 for v in roots)==112
~~~

[fin]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L707-L751
[ratio]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118882-L118978
[desc]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147669-L147691
[count]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119357-L119428
[unit]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L122603-L122614
[ideals]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L120573-L120604
[pin]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121748-L121809
