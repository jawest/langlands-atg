# 403 classes versus arbitrarily large fibres on one definite division group

**Synthesis and a new dyadic test, for review.** Fix the Gaussian division unitary group $G$ of degree five in [Division All Data](FIELD-CUT-DIVISION-ALL-DATA.md), not the matrix group. Two superficially conflicting counts concern different experiments.

* Fix the standard finite level and the trivial real representation. There are 403 classes. The spectral calculation gives one character and 402 noncharacters. Below we argue that **the 402 have pairwise different arithmetic supports**, using a local calculation at 2. Two independent routes to the local test are given below.
* Allow finite level to vary, but fix the trivial real type, determinant one and a single supercuspidal division transfer at 5. For each $b\ge0$ there is a single irreducible arithmetic support with exactly $2^b$ different tensors, each occurring once. The support varies with $b$. These examples are **not at the standard level**, even at $b=0$.

The arithmetic support here is the unitary-normalized semisimple standard representation over $E=\mathbf Q(i)$, not an enhancement, projectivization or integral lattice. The claims about actual tensors use the compact comparison and full-unitary classification inputs below. No general GL inverse is needed for these two experiments. A general inverse on arbitrary geometric five-dimensional inputs is a separate conditional statement.

## 1. One group, two spectral rows

Set $M=\mathbf Q(\zeta_{11})^+$, $L=ME$, $\pi=2+i$, $w=(\pi)$. Form the cyclic algebra of degree five using fifth powering on $M$ and the parameter $\pi/\bar\pi$; the involution is conjugation on $L$ and inversion on the cyclic generator. The resulting $G$ is compact at infinity, matrix unitary away from 5, and at 5 is the multiplicative group of a division algebra over $\mathbf Q_5$ via $w$.

Here is the precise interface to [the spectral audit](FIELD-CUT-U5-SPECTRAL-REFEREE.md) and [the arithmetic audit](FIELD-CUT-U5-ARITHMETIC-REFEREE.md).

* Besides reduced-norm characters, the contributing matrix tensors have **simple** regular conjugate-orthogonal cuspidal base change to $GL_5/E$, with a discrete factor at $w$. Replace the latter by ordinary local Jacquet–Langlands. The compact trace argument compares multiplicities, not only possible supports. The packet input is on the matrix group, with [Chen–Zou, Theorems 2.1, 2.6 and §§3–4](https://ems.press/content/serial-article-files/51452?nt=1), its quasi-split dependencies, and the split localization argument in the spectral audit. A surviving simple parameter permits every relevant finite local choice independently. Each tensor occurs once.
* At any coefficient prime the forward comparison supplies a geometric semisimple $B$; its WD object at $w$ is indecomposable, so $B$ is absolutely irreducible. The other projection over 5 is forced. For a general inverse assume a regular algebraic cuspidal match in the given normalization. The local division test then asks for irreducible Weil dimension five or a single Deligne string of length five. The compact highest weight is the descending labelled $-\mathrm{HT}$ list minus $(2,1,0,-1,-2)$.
* A reduced-norm character gives a different row, with semisimple support $\bigoplus_{j=-2}^2 y\chi_\ell^j$. In ordinary local comparison the inverse JL at 5 has a full Jordan block. A simultaneous mixed realization is $y\otimes\mathrm{Sym}^4 K_\ell(5)\otimes\chi_\ell^{-2}$, with $K_\ell(5)$ the Kummer extension from 5. One must not demand that its direct-sum semisimplification retain that block. See the [arithmetic review, §§3–4](FIELD-CUT-U5-ARITHMETIC-REFEREE.md#3-determinants-pairing-and-the-outside-element) for the multiplier convention and a second realization.

## 2. Standard level

Transport the stabilizers of $\mathbf Z[i]^5$ away from 5 and take the division units at 5. The matrix genus has the standard lattice and a line plus the Gaussian $E_8$ lattice. With level and compact infinity of mass one, the calculation of [the spectral audit, §6](FIELD-CUT-U5-SPECTRAL-REFEREE.md#6-exact-class-numbers-and-individual-tensors-at-standard-finite-level) gives
$$
 \mathrm{mass}_{\rm mat}=\frac1{122880}+\frac1{184320}=\frac1{73728},
 \qquad
 h_G=4\,\mathrm{mass}_{\rm mat}\prod_{j=1}^4(5^j-1)=403 .
$$
The product is the local volume change; four is the order of the scalar stabilizer on the division side. The class number by itself is a dimension at trivial infinity. One-dimensional local invariant spaces, multiplicity one and the determinant-torus calculation are what turn it into one character and 402 different noncharacter tensors.

At 5, unit invariance forces a character of the division valuation quotient. Its discrete inverse is an unramified Steinberg twist. At all odd matrix places the chosen spherical constituent for a given parameter is unique. At infinity the type is fixed. **Commutativity of the dyadic Hecke algebra alone is insufficient**: it proves a fixed line per representation but does not rule out two different spherical members with the same base change. We address precisely that point next.

## 3. A local argument at the ramified prime

Let $K=\mathbf Q_2(i)$, $\varpi=1+i$, $|\,\varpi\,|_K=1/2$ and $J$ the full stabilizer of the standard self-dual lattice in $U(5)(\mathbf Q_2)$. Use a Witt basis of two hyperbolic planes and a unit line. We claim that every irreducible tempered representation with a $J$-fixed vector is a constituent of a **unitary unramified torus induction**, and its standard local parameter determines that spherical constituent. The argument uses the ordinary Langlands classification and tempered LLC compatibility with normalized induction. It does not apply an unramified quadratic-extension comparison theorem at this ramified prime.

### Lattice decompositions

The even-partner argument in [§6.3 of the spectral audit](FIELD-CUT-U5-SPECTRAL-REFEREE.md#63-the-dyadic-fixed-line) gives Iwasawa decomposition for the minimal parabolic $P$: intersect an isotropic flag with the lattice, choose a primitive first vector, and pair it to one with an even-norm partner. Such a partner exists modulo $\varpi$ because the characteristic vector is anisotropic in odd dimension. Rescale and subtract half the partner's norm times the first vector. Project the rest of the flag to the self-dual orthogonal complement and repeat. The last unit line is fixed up to integral isometry by its determinant class, since a unit which is a field norm is a unit norm. Thus $J$ is transitive on these flags. The argument works also in the residual three-space.

The simultaneous decomposition in the same audit gives Cartan representatives
$$
 t_{a,b}=\mathrm{diag}(\varpi^a,\varpi^b,1,
              \bar\varpi^{-b},\bar\varpi^{-a}),\qquad a\ge b\ge0.
$$
Distinct pairs are distinguished by elementary divisors. The diagonal compact in $J$ is the product of two unit groups and the entire central line torus. In particular “unramified” on the inducing torus means the two $K^\times$ characters are unramified and the middle $U(1)$ character is trivial.

### Spherical characters without a residue-characteristic assumption

Evaluate a $J$-bi-invariant Hecke function on the unique fixed line of normalized minimal induction with parameters $z_1,z_2\in\mathbf C^\times$ (values on $\varpi$). This gives a Laurent polynomial by Iwasawa. It is invariant under permutation and inversion by the generic rank-one intertwiners, hence everywhere by polynomial identity. The integrals giving this invariance are also computed below.

The image of the double coset $(a,b)$ has top orbit exactly the signed permutations of $(a,b)$, with nonzero coefficient. Indeed for an upper triangular element of that coset the sorted absolute torus valuations $c\ge d$ satisfy $c\le a,\ c+d\le a+b$. Apply the elementary-divisor minor bounds in sizes one and two to the diagonal minors, including the reciprocal entries. The diagonal representative contributes on an open set, with positive normalized modulus and no phases in that coefficient. This triangularity, ordering first by sum and then first entry, proves the transform is the entire invariant polynomial algebra. Every algebra character is thus evaluation at a pair, unique up to signed permutation (equivalently use symmetric polynomials in $z_i+z_i^{-1}$). The fixed-line character determines its irreducible spherical representation: the compact averaging idempotent gives the usual correspondence between irreducibles it sees and simple modules of the corner algebra.

### Why a nonunitary parameter cannot hide in the tempered spectrum

Move the inducing exponents to the closed positive chamber. Group equal real exponents in the corresponding Levi. On the walls, the unitary part of the Levi induction is a finite sum of tempered irreducibles, exactly one carrying its fixed line. Indeed the Levi has the same integral Iwasawa property and the normalized induction is unitary. The positive real character is now strictly positive on the roots outside this Levi, unless already unitary.

For the standard intertwiner from this parabolic to its opposite, the spherical line has nonzero image. To check this, factor the open-cell integral along a reduced relative Weyl word outside the Levi. At each step the effective rank-one parameter $z$ has $|z|<1$. The interchange step is ordinary $GL_2(K)$; the end reflection is the three-dimensional unitary calculation below. The compact Weyl representatives preserve the lattice. The factorization follows by writing the integration group in successive root subgroups for the inversion set, keeping each multipliable root and its double together. Haar normalizations change the product only by a nonzero constant. No zero-wall rank-one integral is used.

For $GL_2(K)$ the factor with the integral cell of mass one is $(1-z/2)/(1-z)$. For $U(3)$ write the radical in coordinates $x,y\in K$, $\mathrm{Tr}(y)=-N(x)$. In the rank-one Witt basis the primitive-row size of the Weyl translate is $\max(1,|x|_K,|y|_K)=\max(1,|y|_K)$, since $|x|_K=|\mathrm{Tr}(y)|_2\le |y|_K^{1/2}$. The unit coefficient of the norm of the middle line, if present, does not affect the calculation. At size $2^j$, the first torus coordinate has valuation $j$, so the normalized spherical value is $2^{-j}z^j$ (half modulus $|\,\cdot\,|_K$).

Normalize additive measures on $x$ and on the trace-zero direction $i\mathbf Q_2$ by giving their integral lattices volume one. For $j\ge0$ the ball $y\in\varpi^{-j}\mathcal O_K$ has radical volume
$$
 V_j=2^{-\lfloor(2-j)/2\rfloor}\,2^{\lfloor j/2\rfloor}
     =2^{j-1}.
$$
The trace ideal is $2^{\lfloor(2-j)/2\rfloor}\mathbf Z_2$ by the different or the two parity cases directly. This bounds the valuation of $x$ from below by that exponent, and each nonempty $y$ fibre has the second volume displayed. Thus the integral is
$$
 V_0+\sum_{j\ge1}(V_j-V_{j-1})2^{-j}z^j
            =\frac12\,\frac{1-z/2}{1-z}.
$$
In particular its numerator has no zero in the required region.

On the fixed-line Levi constituent, the image of the standard intertwiner is the Langlands quotient (equivalently its opposite realization; see [Ban–Jantzen, Theorem 3.2](https://myweb.ecu.edu/jantzenc/Ban-JantzenGlasnik2016ppt.pdf#page=5)). By induction in stages the preceding integral therefore places the spherical line in the Langlands quotient. A nonzero positive exponent makes this quotient nontempered by uniqueness of Langlands data. Consequently a tempered spherical member has unitary inducing characters.

By [Chen–Zou, Theorem 2.5.1, tempered induction](https://arxiv.org/pdf/2008.01771#page=6), the standard restriction of its parameter is the multiset
$$
                    1,\quad z_1,z_1^{-1},z_2,z_2^{-1}
$$
on Frobenius, with trivial inertia and zero monodromy. Conjugation preserves the unramified characters. The multiset recovers the two reciprocal pairs, including coincidences and signs, hence the spherical Hecke character. This proves the proposed local uniqueness. It does not claim that no nonspherical packet member exists.

### Global consequence

If two of the 402 tensors had the same arithmetic support, the forward comparison would give the same standard parameter at two, hence the same local spherical constituent by §3. All other components were already fixed by support and level. Thus they are the same tensor. In fact, **at this level the 402 noncharacters give 402 distinct irreducible supports**, even though the unrestricted fibre of a support need not be a singleton. At 2 the only possible good types among these unramified lines are $+1$ and $-1$, both base-trivial because base valuations double. The local label equation therefore allows at most two choices there. At every other nonsplit place there is only one. This bounds the full fibre of each of these 402 supports by two.

### Which of the 402 have a second member?

The [integral calculation](FIELD-CUT-U5-DYADIC-AUDIT.md) and the [two-vertex calculation](FIELD-CUT-U5-RATIO-TEST.md) now give the same exact test. Let $D$ be the incidence matrix between the two special levels at 2, retaining quotient repetitions. Let $T_{10},T_{11}$ sum over the 30 and 120 standard neighbours of those vector distances. On a noncharacter eigenline with standard unitary-normalized WD Frobenius $\Phi$ at $1+i$,
$
             D^t D=15I+3T_{10}+T_{11}=4\det(1+\Phi) I.
$
The first identity holds on the entire class space. The constant line has eigenvalue 225. Under the global inputs of §1, the two levels select different tensors precisely on the kernel, equivalently when $-1$ occurs in $\Phi$. So exactly $403-\mathrm{rank}_{\mathbf Q}D$ of the 402 supports have a second member when level can vary. **The rank is 402.** Thus exactly one support doubles, and 401 stay single. This test is now evaluated, as follows.

1. The [global trace comparison](FIELD-CUT-U5-403-TRANSFER.md) moves the division unit test to a signed sum of seven matrix-group flag levels. To transfer nullity one first interpolates the zero-eigenspace projector on the union of the spectra. Simply subtracting rank estimates would not justify the result.
2. The [exact rank certificates and code](FIELD-CUT-U5-403-COMPUTE.md) give the signed sum of nullities $5(1)-5(5)-5(10)+5(27)+5(44)-5(121)+321=1$. An [independent replay](FIELD-CUT-U5-403-REPLAY.md) changes the flag representatives, the choice above 5 and the modular check prime. Neither calculation constructs the division matrix entry by entry. The resulting rank uses the compact trace identity and the dyadic building calculation, not an inverse Galois theorem.
3. The kernel line has $T_{10}=-11$ and $T_{11}=18$. With the packet and arithmetic inputs above, it is the unique support in this experiment with unitary-normalized WD polynomial
$
                    \det(tI-\Phi)=(t-1)(t+1)^2(t^2+3t/2+1).
$
The opposite level supplies the second tensor. Between the two levels there are 403 different noncharacter tensors, plus the constant. The count does not identify a global object among arbitrary levels by one Euler polynomial. This test is about linear arithmetic support, not distinctness of the eigenvalues of this one operator.

## 4. The opposite experiment

Instead fix the primitive order-781 character on the units at the place over 5 in $L$. This gives irreducible five-dimensional Weil support with zero monodromy, not the Steinberg type of §2. The compact type stays trivial. At each selected $p\equiv23\bmod44$ give the five norm-one residue circles distinct exponents $0,4,-4,8,-8$ modulo $p+1$. They sum to zero, each kills fourth roots of unity, and their nonzero differences have absolute value at most 16, strictly below $p+1$. The five local orthogonal lines give four independent sign bits. Each such prime multiplies the arithmetic fibre size by sixteen. Using repeated lines at one last place gives gains one, two or three bits as specified in the [arithmetic audit, §6](FIELD-CUT-U5-ARITHMETIC-REFEREE.md#6-a-determinant-test-and-an-extension-with-prescribed-fibre-size). The zero-bit case uses no auxiliary primes.

Cyclic induction supplies the global cuspidal match. Product-one on the local characters and Gaussian principality fix the determinant and the whole division component. The [prime-rank generalization](FIELD-CUT-PRIME-UNIFORM.md) gives the analogous construction in every odd prime degree. These are powers of two **different tensors over one support**, not high multiplicity of one tensor as in the [special unitary experiment](FIELD-CUT-SU-ONE-PARAMETER.md). The division prime already separates the two experiments before any auxiliary level calculation.
