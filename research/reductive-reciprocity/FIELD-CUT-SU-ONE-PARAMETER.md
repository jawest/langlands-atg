# One parameter, three outcomes on definite special unitary groups

**Research draft.** Fix a CM quadratic extension $E/F$ of a totally real number field, a Hermitian space $V$ definite at every real place, and $n=\dim_E V\ge3$. Put $H=SU(V)$ and $G=U(V)$. The arithmetic group is fixed throughout; only the level and the parameter vary. We count the multiplicity of one irreducible adelic representation, not the dimension of its vectors at some level.

Here is the phenomenon in rank three. At each of $k$ selected primes there are four possible local choices downstairs. Three of them each impose a zero in the global sign equation. The fourth lets us pick any of three nonzero elements of a binary plane. If exactly $s$ places make this fourth choice, the multiplicity is
$$
                         \frac{3^s+3(-1)^s}{4}.
$$
At $s=0,1,2,3,4,5,6$ this gives $1,0,3,6,21,60,183$. All the choices for a given $k$ use **the same list of global Hecke characters**. This is why counting global parameters and counting automorphic copies are different questions.

## Theorem on the full-unitary inputs below

Protect any finite set of finite places. There is a positive-density supply of other inert places. For **each** set $S$ of $k\ge2$ distinct places in this supply one can choose a single regular elliptic character parameter for $G$ with the following properties.

* Among the tensors for $H$ assembled by restricting local members, there are tensors of multiplicity zero, one, and $M_n(k)$ in the full cuspidal space. Zero denotes a genuine absence. All are tempered locally, trivial at infinity and on the adelic center. They agree at **every** place outside $S$ for this parameter. They are nonspherical at every place of $S$. The protected and auxiliary components can be held fixed even as $S$ varies.
* The large count can be taken to be
$$
 C_n(l,r)=l![z^l]\big((\sinh z)^r(\cosh z)^{n-r}+(\sinh z)^{n-r}(\cosh z)^r\big),
 \qquad
 M_n(k)=\begin{cases}
 C_n(k,0)& k\ \text{even},\\
 d_n C_n(k-1,2)& k\ \text{odd},
 \end{cases}
$$
where $d_4=2$ and $d_n=n$ otherwise. In particular $M_n(k)\asymp_n n^k$ on **both** parities. The edge construction need not be optimal; see the sharp case below. For odd $n$ one can instead use the all-edge count $C_n(k,0)$ whenever $k$ is even or $k\ge n$.
* For any coefficient prime the model has one projective unitary Galois section up to conjugation recovered by the good split projective Frobenius classes. This concerns the section of the specified character parameter, **not** an assignment of a global automorphic representation to an absent tensor. It neither classifies all possible inner forms nor presupposes a general reciprocity theorem.

The spectral assertions take the full unitary classification results as stated. The underlying local and global arguments, including their dependencies, are detailed in the [odd CM report](FIELD-CUT-SU-FIELDS-REFEREE.md), the [even construction](FIELD-CUT-SU-EVEN-FIELDS.md) and the [even CM report](FIELD-CUT-EVEN-CM-REFEREE.md). The simultaneous comparison and counts below are consequences, not independent verification of those inputs.

## Proof

**1. Make the local symmetries large and the global symmetry trivial.** Use the consecutive lines $L_j=L_0\lambda^j$ for $0\le j<n$. At infinity they have distinct half-angular exponents $(n-1)/2-j$ at each chosen embedding. This produces the trivial compact member. At each selected place the ratio $\lambda$ has order exactly $n$. Locally the list is a circle; globally it is an interval. A local translation can therefore rotate the entire list while no nonidentity translation preserves it globally.

For odd $n$ take the powers $(n-1)/2-j$ of a base-trivial character of angular exponent two. For even $n$ take powers $n-1-2j$ of a character of angular exponent one restricting to the quadratic character of $E/F$ on base idèles. The selected residue characters before squaring have order $2n$ in the even case. This extra factor ensures triviality on the derived center. In either case the product of the lines is one. At finitely many nonsplit places, including any negative finite sign, use fixed local data with ratio order greater than $n$ as needed. One large inert auxiliary place corrects the character on roots of unity and absorbs the remaining packet sign. The global product formula for the signed determinant is what makes its required label relevant. The target is chosen to be zero.

For the prime supply, enlarge the protected split set by generators for the finite split valuation quotient of the norm-one torus. At new primes ask for complex conjugation in the extension adjoining roots of the corresponding norm-one units and roots of unity, of degree $n$ or $2n$ in the radical prescription. Each radical then reduces into the norm-one residue group, since Frobenius inverts it. This makes each local change trivial on the protected split groups, **including uniformizers**. Chebotarev gives positive density. See the two constructions above for the extension over class groups, auxiliary order and pure-form signs. The data at protected places are fixed by the construction, not freely prescribed in advance.

**2. Count distinct words, not intertwiners.** Let $W$ be the even subspace of $\mathbf F_2^n$ and $T$ the cyclic shift. The allowed marks upstairs at a selected place are the words of $W$. A restricted tensor determines an orbit $O_v$ of such words at each $v\in S$. It has multiplicity
$$
             m(\sigma)=\#\{(x_v)\in\prod_v O_v:\ \sum_v x_v=0\}. \tag{1}
$$
An orbit of size $l$ gives $n/l$ **different** local constituents, each with this answer. It does not give an extra factor $n/l$ in (1). Distinct orbits have disjoint restrictions. At other places take one fixed constituent, the spherical one wherever applicable. Sphericity downstairs at a selected place would imply sphericity of an upstairs determinant twist, impossible since the inertia ratios are nontrivial.

Here is why (1) counts actual copies. The full-unitary generic packet formula admits the zero-sum words once each. Local determinant twisting transports the labels. The cyclic stabilizer gives a commutative restriction algebra, hence local multiplicity one. At split places even a torsion ratio has cyclic stabilizer; select the unique standard spherical tail. Fourier expansion along the determinant quotient identifies the inner product after restriction with the sum of upstairs inner products against automorphic determinant twists. The distinct infinity weights exclude nontrivial global self-translations. The admitted words thus restrict isometrically and orthogonally. Use the whole upstairs spectrum, **not** just a chosen scalar character; the [central defect example](FIELD-CUT-UNITARY-DEFECT-CLASSIFICATION.md) explains why.

Conversely, a contributing competitor has the same local ratios at good places. A longer Arthur string is excluded by the absolute values at a good split place. For the resulting weak transfer $\Sigma$ compare the incomplete Rankin product of $\Sigma$ with $\Sigma^\vee\otimes\lambda^{-1}$. Its pole order at one is $n-1$ from the model. An upper bound is the number of ordered adjacent twist matches among the cuspidal blocks. These form disjoint paths since the ratio has infinite order at infinity. Hence there must be $n$ lines in one path, the original list up to common translation. This descends to a determinant twist by base restriction and Hilbert 90. Untwisting leaves the restriction unchanged. The [compact restriction formula](FIELD-CUT-SU-RESTRICTION-TEST.md) explains density and why no additional copies hide outside the upstairs comparison.

The theorem inputs here include [Chen–Zou, JEMS, Theorems 2.1 and 2.6](https://ems.press/content/serial-article-files/51452?nt=1#page=12), with the dependencies discussed on p. 4771, [their local Theorem 2.5.1 and Proposition 7.2.3](https://arxiv.org/pdf/2008.01771#page=6), [Ichino §5.3](https://arxiv.org/pdf/2002.09148#page=13), ordinary split correspondence and the [Rankin pole bound](https://people.math.osu.edu/cogdell.1/pcmi-www.pdf#page=48). Neither the December arithmetic manuscripts nor a special-unitary packet conjecture are inputs.

**3. Vary only the marks.** All zero marks yield one copy. One edge orbit and otherwise zero yields none. For even $k$ take every orbit to be the adjacent pairs $e_j+e_{j+1}$, indices modulo $n$. The binary boundary map of the cycle has just the two constant words as kernel. The possible parity vectors of edge usage are therefore all-even or all-odd, giving $C_n(k,0)$. For odd $k$ take one orbit of distance-two pairs $e_j+e_{j+2}$ and otherwise adjacent pairs. There are $d_n$ distinct distance-two pairs; each is the boundary of two consecutive edges, or of their complement. This gives exactly the displayed count and is positive already at three slots. For $n=3$ the two orbits coincide. The exponential growth follows by expanding the hyperbolic functions: the leading constant on even lengths is $2^{1-n}$ for odd $n$, $2^{2-n}$ for even $n$, and on odd lengths multiply this by $d_n/n$.

**Sharp case at zero target.** For $n=2^r-1$, $r\ge2$, the maximum in (1) over all markings at the same $k\ge2$ selected primes, without changing the parameter or any other component, is exactly
$
                     \frac{n^k+(-1)^k n}{n+1}.
$
For example, in dimension 15 at three primes the distance-two construction gives 30 copies. The maximum is **210**.

Order the nonzero elements of $\mathbf F_{2^r}$ by powers of a primitive element. Evaluating binary linear functionals on that list gives an invariant subspace of size $n+1$. Its nonzero words have even weight $2^{r-1}$ and form a single orbit. Use this same orbit at every selected place. Its character sums on the subspace are $n$ at the trivial character and $-1$ elsewhere, giving the displayed count by Fourier inversion.

For the upper bound, let $Y_v$ be the sum of a uniformly random binary character over $O_v$. Then $1\le Y_v^2\le n^2$ by odd cardinality and $\mathbf E Y_v^2=|O_v|\le n$ by orthogonality. Bounding $x^{k/2}$ by its endpoint chord and applying Hölder to the Fourier formula gives
$
            m(\sigma)\le\prod_v(\mathbf E|Y_v|^k)^{1/k}
                       \le\frac{n^k+n}{n+1}.
$
This settles even lengths. At odd lengths the gap to the construction is less than two. If a full orbit occurs, simultaneous rotation makes every count divisible by $n$, so the gap cannot be used. Otherwise each orbit has size at most $n/3$ and the last letter is forced, giving at most $(n/3)^{k-1}$, strictly smaller. For the stronger equality classification see the [finite audit](FIELD-CUT-DYADIC-REFEREE.md). This is not a bound on the unrestricted spectrum.

**4. Recover the arithmetic section.** The ratios are algebraic anticyclotomic characters even in the half-angular case. Take their class field avatars. In inverse-transpose coordinates the section over $E$ is the projective diagonal list of the ratios to the initial line, and a complex conjugation acts by the outer involution alone. For a competitor, cofinite split tests make the semisimplification of its adjoint representation a sum of characters. The derived image is then projectively unipotent. On the associated graded a regular split element with nontorsion ratios forces projectively commuting matrices to be diagonal. The unitary section relation pairs an invariant upper flag with an opposite one having complementary constituents, splitting every extension. See [Opposite Flags §§1–3](FIELD-CUT-OPPOSITE-FLAGS.md) for the full projective matching argument and the stronger density test. Here the ratios are independent of the marks.

## How many tensors give each outcome?

Keep the choices outside $S$ fixed. Write $l(O)=|O|$. At each selected place the number of different local restrictions in this experiment is
$$
             D_n=\sum_{O\subset W}n/l(O)
$$
with the sum over rotation orbits. Thus there are $D_n^k$ tensors. Simultaneously rotating any admitted word gives exactly $\mathrm{lcm}_v\,l(O_v)$ words in its orbit. Therefore a multiplicity-one tensor must use only singleton orbits. There is only zero in odd dimension, and zero and the all-ones word in even dimension. This proves the **exact number** of multiplicity-one tensors:
$$
                   n^k\quad(n\ \mathrm{odd}),\qquad
                   2^{k-1}n^k\quad(n\ \mathrm{even}).
$$
In even dimension we must choose an even number of all-ones words. In either parity at least $k n^{k-1}$ tensors are absent by the one-edge test.

For odd prime $n$ there is a particularly short total. Every nonzero orbit has size $n$, so $D_n=n+(2^{n-1}-1)/n$. Summing multiplicities over the tensors amounts to assigning weight $n$ to zero and one to every other word in $W$. Its Fourier coefficients are $2^{n-1}+n-1$ at the trivial character and $n-1$ elsewhere. Thus the **total number of copies** is
$$
   \frac{(2^{n-1}+n-1)^k+(2^{n-1}-1)(n-1)^k}{2^{n-1}}.
$$
This is neither the number of tensors nor the dimension at a common level.

For $n=3$ the four choices per place give precisely $\binom ks3^{k-s}$ tensors with $s$ edge slots. For example:

| Selected primes | Tensors | Absent | Multiplicity one | Largest multiplicity | Total copies |
|---:|---:|---:|---:|---:|---:|
| 2 | 16 | 6 | 9 | 3 | 12 |
| 3 | 64 | 27 | 27 | 6 | 60 |
| 4 | 256 | 108 | 81 | 21 | 336 |

The plane has only one nonzero orbit, so the formula at the start follows by its Fourier sums $3,-1,-1,-1$. The [finite-unramified example](FIELD-CUT-SU-FINITE-OBSERVATIONS.md) realizes this calculation over $\mathbf Q(\sqrt{77})$ without the auxiliary prime. The constructions vary the parameter when $S$ varies. No single fixed parameter is claimed to have unbounded individual multiplicities here.
