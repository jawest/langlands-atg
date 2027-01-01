# The two special levels of the Gaussian quintic division group

**Independent review draft.** The global conclusions are conditional on the inputs below and direct checking of the building and packet comparisons. The numerical result quoted for the class set is not a calculation of the rank of the incidence matrix.

## Result and inputs

The proposed separation in [403 Supports, §§1–3](https://github.com/jawest/langlands-atg/blob/7a3996616cb17c27a372a66a95bf4a5d28d86258/research/reductive-reciprocity/FIELD-CUT-U5-403-SUPPORTS.md) survives. There is also an exact second-level test. Keep the division units at 5, the indicated standard lattices away from 2 and 5, and trivial infinity throughout. At 2 take first the full standard stabilizer $J$, then the full stabilizer $J'$ of an incident vertex of the other special type. Write $X,X'$ for the finite class sets. Define $D:\mathbf C[X]\to\mathbf C[X']$ by summing over the incident standard vertices at each opposite vertex, **with repetitions on the quotient**.

* Both sets have 403 elements. The two levels see the same 402 noncharacter arithmetic supports, once each at each level.
* On a standard eigenline let $s$ be the unitary-normalized standard Frobenius at $1+i$ over $\mathbf Q(i)$. Then
  $$
                 D^*D=4\det(1+s)
  $$
  on that line. The parameter there has trivial inertia and zero monodromy. At a zero the two levels select **different** tensors. At a nonzero they select the same tensor.
* The number of the 402 supports admitting a second tensor even with unrestricted finite level is exactly $403-\mathrm{rank}_{\mathbf Q}D$. Each such fibre has size two. This is an effective criterion. No numerical rank of the global matrix is asserted here.

The group has $E=\mathbf Q(i)$, $M=\mathbf Q(\zeta_{11})^+$, cyclic algebra $(ME/E,5\text{-power},(2+i)/(2-i))$ and involution conjugating $ME$ over $M$ and inverting the cyclic generator. Take its isometry group. Use the projection $2+i$ at 5. Support means the full semisimple five-dimensional arithmetic representation over $E$, with fixed coefficient identification and normalization.

Here are the global dependencies taken from the [spectral audit, §§2–6](https://github.com/jawest/langlands-atg/blob/7a3996616cb17c27a372a66a95bf4a5d28d86258/research/reductive-reciprocity/FIELD-CUT-U5-SPECTRAL-REFEREE.md) and [arithmetic audit, §§1–3](https://github.com/jawest/langlands-atg/blob/7a3996616cb17c27a372a66a95bf4a5d28d86258/research/reductive-reciprocity/FIELD-CUT-U5-ARITHMETIC-REFEREE.md). This review replaces the dyadic argument independently.

1. The standard mass gives $4\prod_{j=1}^4(5^j-1)/73728=403$. The only standard character is the constant. On the noncharacter row the compact trace comparison and the simple generic matrix classification give regular conjugate-orthogonal cuspidal $\Pi$ on $GL_5/E$, discrete at the chosen place over 5. Each relevant tensor occurs once, independently of the finite label choices. Here the reduced global component group is trivial. See [Chen–Zou, Theorems 2.1 and 2.6](https://ems.press/content/serial-article-files/51452?nt=1) for the matrix input and [Caraiani, Theorem 1.2](https://arxiv.org/pdf/1010.2188#page=2) for finite temperedness. The transfer to division groups is a separate input.
2. The forward arithmetic comparison gives the support, absolutely irreducible by the indecomposable WD at 5. Equality of supports forces equality of $\Pi$ already by Frobenius comparison almost everywhere and strong multiplicity one. Thus no inverse Galois theorem or deduction of local monodromy from local semisimplification is needed. At the coefficient prime the Frobenius in the test denotes WD Frobenius via local compatibility, never the action of an arbitrary Galois lift on a ramified representation.

## 1. Which vertex, and which parameters?

Put $K=\mathbf Q_2(i)$, $\pi=1+i$, $H=U_5(\mathbf Q_2)$, $L=\mathbf Z_2[i]^5$. The standard form admits an integral Witt basis with two planes and a line of norm one. Indeed the odd local space has Witt index two by hermitian classification. A primitive isotropic vector reduces into the even hyperplane modulo $\pi$, where the form is alternating nondegenerate since the characteristic vector has odd norm. Pair with a vector in that hyperplane, normalize the pairing to one, then subtract half the partner's norm times the isotropic vector. Split off this unimodular plane and repeat in the odd complement. The residual unit is a norm by determinants and therefore a unit norm.

Use [Jie Yang, §2.4, (2.8), Proposition 2.19, pp. 11–12](https://arxiv.org/pdf/2406.16774v2#page=11), including the norm description preceding the proposition. In base valuation the best trace-one valuation is $\delta=-1/2$. Indeed $(1+bi)/2$ for $b\in\mathbf Q_2$ attains that maximum for odd units by squares modulo four. For $m=2$, $\pi\Lambda_m$ is precisely the sublattice $L_e$ of even norms in $L$. In the Witt basis only the middle coordinate must be divisible by $\pi$. Conversely $L_e^\#/L_e$ is cyclic of length two, so the intermediate lattice of length one is forced. Thus $J$ is exactly the full stabilizer of $v_m$. For $J'$ use $\Lambda_0$ in the same chamber. In passing from similitudes to isometries one can read the stabilizers directly from the graded lattice chains. A shift on the chain is impossible for an isometry by volume. Also a similitude multiplier is a norm by taking determinants in odd degree, so isometries have the same action on the reduced building as similitudes. No identification of a connected parahoric with the full unitary stabilizer is required.

In the coordinates of Yang's affine roots, multiply by two and put $v_m$ at zero. The walls are $x_i\pm x_j\in\mathbf Z$, $2x_i\in\mathbf Z$. The other endpoint is a signed permutation of $\omega=(1/2,1/2)$. The torus in the minimal parabolic has factors $K^\times,K^\times,U_1$. Its translations are exactly $Q=\mathbf Z^2$ by the two uniformizer valuations. Thus $H$ preserves the two types, with translation lattice $Q$ and signed permutation group $W$. We use the standard Bruhat–Tits building properties of strong transitivity (already for the simply connected derived group), Weyl distance for chamber pairs and the apartment at a chamber at infinity. In particular special stabilizers are transitive on spheres of given vector distance and on boundary chambers. For type preservation one can also use the determinant onto $U_1$ realized on the middle line in the pointwise apartment fixer.

Here is a way to certify all thicknesses without a smooth naive lattice model. Let $q_0,q_1,q_2$ count the *other* chambers on the three panels. Each is at least two. Translation by $(k,0)$ crosses $k$ walls of each end type and $2k$ middle walls, by the displayed arrangement. For a chamber stabilizer $I$ and corresponding diagonal translation $t^k$,
$$
 [I:I\cap t^k I t^{-k}]=(q_0q_2q_1^2)^k.
$$
This follows by counting galleries of a fixed reduced type. The index is at most $C2^{4k}$. To see this take a sufficiently small exponential lattice inside $I$, split by the adjoint weight spaces for the translation. On the two mixed positive roots the parameters scale as $\pi$ up to units or conjugation, on the short root as $\pi$, and on the double root as $2$ on a base-field line. These are the upper triangular entries linking the moving isotropic line with the second plane, middle line and dual line respectively. The opposite roots give inverse scales. In the intersection of the lattice with its translate the four contracting factors therefore cost $2^k$ each. One may take ordinary integral lattices on the three $K$ coordinates and the one $\mathbf Q_2$ coordinate, then shrink uniformly. Exponentiation respects conjugation on this intersection and Haar measure there is comparable to additive volume with fixed constants. Taking $k$th roots forces
$$
                         q_0=q_1=q_2=2.
$$
In particular the reduced $C_2$ convention for **both** special types in [Parkinson, §1, p. 6, case (v)](https://arxiv.org/pdf/math/0604058#page=6) applies despite the nonreduced relative roots.

## 2. Reduced spherical spectrum and actual induction

Use [Parkinson, *Spherical harmonic analysis on affine buildings*](https://arxiv.org/pdf/math/0604058), Proposition 1.5, (1.8), Theorems 1.6, 3.22 and 6.2, and Corollary 5.5. Write $P=Q+\mathbf Z\omega$. On both types together the normalized sphere averages $A_\lambda$ have polynomial algebra $\mathbf C[P]^W$ under the Macdonald transform. More precisely this is the invariant Laurent algebra, and the averages for integral distances form its even part $\mathbf C[Q]^W$. Indeed the monomials of (1.8) have common coset $\lambda+Q$ by the coroot denominators. The even part on a single type is exactly the full bi-stabilizer algebra with stabilizer volume one, by transitivity. It acts faithfully there by evaluating on a point mass.

For clarity, this use of both types does not postulate a group element interchanging them. A tempered spherical irreducible gives a character on the even algebra by commutativity and simplicity of its fixed vectors. By weak containment it is bounded by the regular norm, which equals the norm on the single type by compression to invariant functions on $H$ and inversion. This is at most the two-type norm. Hence the character extends to the closure of the even subalgebra, and then to the full commutative unital spherical $C^*$-algebra by restriction of spectra. All parameters $\tau_\alpha$ in Parkinson are 2, so Corollary 5.5 gives a unitary $u:P\to S^1$. Put $z_i=u(e_i)$.

The identification with normalized induction is essential. Point the positive sector at the upper triangular Borel $B$ and take $x$ the vertex in use. For $g=bk$ with $k$ fixing $x$, let $a_i$ be the upper diagonal valuations of $b$. The sector displacement $h(x,gx;B)$ in Parkinson's Theorem 3.4 is $-a$: the unipotent fixes a subsector and the diagonal translates by negative valuation. Equivalently one reads the difference of distances to a common sufficiently deep point in the sector. Equation (3.5) gives $r^\mu=2^{2\mu_1+\mu_2}$ from the four positive $C_2$ roots. Thus
$$
 (ur)^{h(x,gx;B)}=z_1^{-a_1}z_2^{-a_2}\,2^{-2a_1-a_2}.
$$
The last factor is $\delta_B^{1/2}$, by the root scales in §1 and the analogous second coordinate with mixed weights $a_1-a_2,a_1+a_2$. This is the normalized principal series fixed function, with trivial compact torus character. Averaging over the stabilizer equals integration against Parkinson's $\nu_x$ since that probability is invariant and boundary chambers form one orbit. Theorems 3.22 and 6.2 give exactly the claimed Hecke eigencharacter. Inverting the two unitary parameters has no effect. The induction has a single fixed line by Iwasawa and therefore a unique spherical constituent. Two irreducible unitary spherical representations with this character coincide by their normalized matrix coefficients. The same reasoning holds at the other vertex.

By [Chen–Zou, Theorems 2.5.1(2),(5),(7) and 2.5.3, pp. 5–7](https://arxiv.org/pdf/2008.01771#page=5), applied in stages from the trivial $U_1$, the standard WD restriction is unramified with $N=0$ and multiset
$$
                       1,z_1,z_1^{-1},z_2,z_2^{-1}.
$$
Here (7) is the tempered induction statement. Removing one 1 and pairing reciprocals recovers the $W$-orbit even at coincidences. Thus each type separately sees exactly one member of this packet. Among unramified lines precisely the signs are conjugate self-dual, both orthogonal since the base valuations double. The positive line has odd multiplicity, the negative one even. The scalar condition fixes the positive determinant bit and leaves one free bit exactly when $-1$ occurs, even if it occurs four times.

At odd inert primes the extension is unramified and the negative unramified sign restricts nontrivially to base uniformizers, so only the positive bit is good. Split places have no packet ambiguity. Division-unit invariance forces an unramified valuation character at 5 with discrete inverse an unramified Steinberg twist, uniquely fixed by support. The compact infinite type is unique. With the inputs above this proves the separation and fibre sizes. It remains to show that changing vertex actually realizes every available second choice.

## 3. A minuscule calculation and a converse

The unnormalized incidence on the building is $15A_\omega$. Indeed $q_{t_\omega}=2^3$ and the Weyl quotient contributes $1+1/2+1/4+1/8$ by Proposition 1.5. Its transform is
$$
             15 P_\omega(u)=\sqrt8\sum_{\nu\in W\omega}u^\nu .
$$
For instance expand (1.8) in the negative simple coroot cone. Each orbit term starts at its orbit exponent and moves down. The only dominant weight below $\omega$ in its coset is itself. At $\omega$ the two stabilizing terms contribute $1+1/2$, divided by $W(1/2)=(1+1/2)^2(1+1/4)$ and by $\sqrt8$, before multiplication by 15. Hence the square acts on either type by
$$
             8(2+z_1+z_1^{-1})(2+z_2+z_2^{-1})=4\det(1+s).
$$
The extension of $u|_Q$ cancels. These polynomial identities include singular parameters. In unnormalized integral-distance sums $T_{ab}$ the square is
$$
                    15\,1+3T_{10}+T_{11}.
$$
Indeed only these distances occur by the vector triangle inequality. The diagonal counts 15. At $(1,1)$ equality of ordinary distances forces the unique geodesic midpoint. The two sphere sizes are 30 and 120 by Proposition 1.5, so row sum 225 forces the remaining coefficient.

Nonzero incidence connects the two fixed lines in the same representation. Vanishing alone could merely mean orthogonal lines. To exclude that possibility, every mixed double-coset operator from one type to the other is generated by incidence times even operators. Under (1.8) the odd part is a free rank-one module over the even part generated by the orbit sum at $\omega$. Indeed multiply that sum by the orbit sum at any dominant integral $\lambda$. The highest dominant term is $\lambda+\omega$ with positive coefficient and all others are lower in dominance. Every dominant half-integral pair arises this way, proving generation by induction, and there are no zero divisors. Restrict the resulting convolution identities to the indicated source and target types. Each mixed sphere is one double coset by strong transitivity, so all mixed operators are covered. If incidence kills a fixed vector, every projection of every translate to the opposite fixed space vanishes. Irreducibility forces that space to be zero. The other spherical constituent constructed in §2 must therefore be different. This proves the converse without a choice of Whittaker normalization.

## 4. A finite trace prescription

Both stabilizers have equal volume by the two incidence degrees. On the division group every class stabilizer at either level has order four. It is finite, and noncentral torsion would give a cyclotomic compositum of degree five over $E$ by primality of the division degree. This would require $\varphi(m)=5$ or $\varphi(m)=10$ with $E\subset\mathbf Q(\zeta_m)$, both impossible (for 11 and 22 the quadratic subfield is $\mathbf Q(\sqrt{-11})$). All four scalar units persist. Hence counting measure gives the adjoint by transpose, and equal mass gives 403 classes also at the other level. Both sets of 402 noncharacter lines already correspond by §2 and global independence, leaving the constant at both levels.

For standard representatives $g_j$ construct $T_{10},T_{11}$ by listing the right cosets of the corresponding local double cosets, supported at 2. Increment entry $(j,k)$ for each representative $h$ with $g_j h$ equivalent to $g_k$. This comparison is finite: intersect the rational algebra with the local additive lattices $g_k\mathcal O_v (g_j h)^{-1}$ where $\mathcal O_v$ denotes the standard lattice endomorphism order or division order. Enumerate the resulting lattice at positive definite real trace norm $\mathrm{Tr}(a^*a)=5$ using complex matrix trace and retain $a^*a=1$. Integral containment implies equality for the resulting local isometries by determinant valuation at nonsplit places and by testing both projections at split places. The same enumeration of bounded denominators constructs class representatives if needed: enumerate finite adelic cosets by bounded local denominators and finite precision, discarding equivalents until 403 are found. Locally one can enumerate the desired spheres by translates of the diagonal representative under $J$ until 30 or 120 distinct lattices appear. A dense enumeration uses the Cayley transform of rational dyadic skew-hermitian matrices in the Witt basis, retaining integral isometries. The omitted determinant divisor has empty interior.

Set $R=15I+3T_{10}+T_{11}$. Compute $p_j=\mathrm{tr}(R^j)$ through $j=403$ or count the corresponding weighted closed walks. With $c_0=1$, set
$$
           c_j=-\frac1j\sum_{i=1}^j c_{j-i}p_i.
$$
The multiplicity of zero in $\sum c_j t^{403-j}$ counts precisely the doubled supports. The constant contributes 225. To identify individual supports take the simultaneous away-from-2 Hecke lines in $\ker R$. Split-prime Hecke data suffice here: the degree-one primes of $E$ away from 2 have density one among its primes and both projections are known by conjugate duality. Chebotarev and semisimplicity therefore distinguish the arithmetic supports. Successively refining by split Hecke operators terminates when lines are obtained. Neither trace alone nor a coincident dyadic eigenvalue identifies two global supports.

## 5. Reproducible local checks

The following checks the mass, the integral operator identity on test values by independent Weyl summation, the constant row and the repeated negative sign. It does not enumerate the global quotient.

~~~python
from fractions import Fraction as F
from itertools import permutations, product
from math import prod
assert 4*prod(5**j-1 for j in range(1,5)) == 403*73728
W = (1+F(1,2))**2*(1+F(1,4))
def sphere(a,b,z,w):
    total = 0
    for u,v in permutations((F(z),F(w))):
        for i,j in product((1,-1),repeat=2):
            x,y = u**i,v**j
            roots = (y/x,1/(x*y),1/x,1/y)
            total += x**a*y**b*prod((1-r/2)/(1-r) for r in roots)
    size = {(1,0):30,(1,1):120}[a,b]
    return size*total/(W*2**(2*a+b))
for z,w in [(4,2),(3,5),(-1,2),(-2,3),(7,-1)]:
    A,B = sphere(1,0,z,w),sphere(1,1,z,w)
    x,y = z+F(1,z),w+F(1,w)
    assert A == 4*(x+y)+3 and B == 8*x*y+4*(x+y)+8
    assert 15+3*A+B == 8*(2+x)*(2+y)
    if (z,w)==(4,2): assert (A,B)==(30,120)
for x,y,expected in [(-2,-2,0),(-2,2,0),(2,2,128),(0,0,32)]:
    assert 8*(2+x)*(2+y)==expected
print("local checks passed")
~~~

In particular four negative lines do not give two independent extra choices. Also, treating the two vertex types as conjugate under the unitary group would erase exactly the distinction this calculation detects.
