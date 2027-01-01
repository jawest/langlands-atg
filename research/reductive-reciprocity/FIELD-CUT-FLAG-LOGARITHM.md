# A flag logarithm and the odd-prime division case

**Research draft.** See the [local review](FIELD-CUT-DIVISION-LOCAL-REFEREE.md), [rational-orbit proof](FIELD-CUT-DIVISION-GLOBAL-REFEREE.md) and [spectral hypotheses](FIELD-CUT-DIVISION-SPECTRAL-REFEREE.md). The flag function and its division-unit transfer are already in [J. Cohen, §8, particularly Propositions 8.9, 8.11 and 8.12](https://doi.org/10.4153/CJM-2017-017-5). The formal logarithm below is an alternative way to see the proper constant-term vanishing.

 The [compact cubic argument](FIELD-CUT-UNITARY-BOUNDARY.md) suggests a reduction in every **odd prime degree**. The apparent obstacle is the repeated-eigenvalue orbital integral at the split test place. There is a short elementary way around it: take the logarithm of the generating series of finite flag representations. Its proper constant terms vanish, including on singular elements. No auxiliary lattice in a centralizer is needed.

We give the local calculation first. The global deduction below uses compact trace comparison, the cited classification and local transfer theorems, not an assertion that those inputs are newly proved here. No novelty or priority claim is intended.

## 1. A test function independent of the residue characteristic

Let $k$ be a finite extension of $\mathbf Q_p$, with integers $\mathcal O$, uniformizer $\varpi$ and residue field $\kappa$. Here the matrix size $n$ is arbitrary. Put $P=GL_n(k)$, $K=GL_n(\mathcal O)$ of mass one. For a positive composition $a=(a_1,\dots,a_h)$ of $n$, let $V_a$ be the permutation representation of $GL_n(\kappa)$ on flags with successive quotient dimensions $a_i$, including the last quotient up to the whole space. Inflate its character to $K$ and extend by zero outside $K$. Define
$$
 f_n=\sum_{a\models n}(-1)^{h-1}\frac{n}{h}\,\mathrm{tr}\,V_a.
$$
These are actual functions, not just traces modulo the cocenter. Equivalently each summand before weighting is the $K$-conjugation average of the mass-one idempotent of the corresponding lattice-chain stabilizer.

**Vanishing lemma.** If a semisimple element has characteristic polynomial divisible by at least two distinct irreducible factors, its ordinary orbital integral against $f_n$ is zero, with arbitrary multiplicities.

To see this, for a two-block finite parabolic with unipotent radical $U$ consider the invariants in $V_a$. If the blocks have dimensions $s,t$, the formula is
$$
 (V_a)^U=\bigoplus_{b_i+c_i=a_i,\ \sum b_i=s,\ \sum c_i=t}
                    V_{b^+}\boxtimes V_{c^+}.
$$
The superscript deletes zero steps. In fact the intersections of a flag with the first summand and the projections into the second are complete invariants of a $U$-orbit: choose a basis of the projected flag adapted to its jumps, lift each vector at that jump and remove all its first coordinates by one shear. Conversely every such pair of flags gives an orbit. The invariants are the permutation module on these orbits.

Let $Z$ and $W$ be the positive-degree series of trivial representations, respectively in the two factors, with multiplication by finite parabolic induction and degree recording dimension. Products of their homogeneous terms give precisely the $V_{b^+}$ and $V_{c^+}$ by flags in stages. The orbit formula says the bidegree $(s,t)$ of the restricted $f_{s+t}/(s+t)$ is the corresponding term of
$$
 \log(1+Z+W+ZW)=\log(1+Z)+\log(1+W).
$$
Only the two series from **different** factors need commute. Every mixed term is zero. Hence the average of $f_n(m u)$ over the finite radical is zero for every Levi element, not just a regular one.

The same is true of integration over the local radical on the group over $k$. If $mu\in K$ for a standard two-block parabolic, both diagonal blocks must be integral invertible and $u$ integral. The integral reduces to the preceding finite average. To pass to the orbital integral put the coprime primary summands on opposite sides of such a decomposition and write the element as $\mathrm{diag}(A,B)$. Its full centralizer lies in the Levi. In Iwasawa coordinates first integrate along the radical; $K$-conjugation does not alter the test. After Levi conjugation the two blocks still have disjoint spectra. Conjugation by the radical gives the off-diagonal block $AX-XB$ in the new coordinates, an invertible linear substitution by coprimality. The inner integral is therefore zero. This proves the lemma.

**Elliptic normalization.** For an elliptic regular $\gamma$ of determinant valuation zero, let $C=k[\gamma]^\times$ and $Z_0=\langle\varpi I\rangle$, with counting measure on $Z_0$. Then
$$
 O_\gamma(f_n)=n/\mathrm{vol}(C/Z_0).
$$
Indeed $C/Z_0$ is compact. Integrating first over $Z_0\backslash P$ amounts to summing over all $\gamma$-stable lattices up to homothety, since unit scalars preserve every lattice and $K$ has mass one. At each such vertex the fixed flags of length $h$ count the fixed simplices with $h$ vertices **pointed at that vertex**, via the intermediate lattices between the lattice and its uniformizer multiple. Summing over all compositions there is one such flag per pointing. Thus the factor $1/h$ removes the pointing exactly. The fixed complex is finite: a stable lattice is a module over the order $\mathcal O[\gamma,\gamma^{-1}]$, and saturation to the maximal order changes it by bounded index. It is nonempty since the eigenvalues are units. It is contractible by convexity in the reduced building; determinant valuation zero precludes inversions. Its Euler characteristic is one. Dividing by $\mathrm{vol}(C/Z_0)$ gives the formula. If the determinant valuation is nonzero the integral is zero.

For the degree-$n$ division algebra the mass-one unit test has precisely this elliptic orbital integral: modulo $Z_0$ there are $n$ unit cosets by reduced valuation. This matches centralizer measures via the common field. The local calculation works even when $p\mid n$.

## 2. Why prime degree is special

Now let $n$ be an odd prime. Every noncentral element of a local division algebra of degree $n$ generates a degree-$n$ field. On the matrix side, any semisimple element not scalar or regular elliptic has at least two coprime primary factors. Indeed if the polynomial is $Q^m$, primality forces $Q$ linear or $m=1$. Section 1 gives the needed vanishing at **all** nonmatching noncentral semisimple classes.

To transfer an arbitrary compactly supported locally constant division test, first cover its central part by central translates of the unit test cut by compact open sets in characteristic-polynomial space and multiplied by constants. This works because a scalar polynomial has a unique division preimage, the coefficient map is proper on the compact slices of fixed reduced valuation, and trace divided by $n$ recovers the scalar. Use the identical cuts and translates of $f_n$ on the matrix side. The residual compact support is regular, and the ordinary regular transfer of [Badulescu §4.6](https://arxiv.org/pdf/0704.2920#page=26) can be taken inside the regular elliptic locus: cut the transfer by the inverse image of a compact open neighborhood of the residual polynomial image inside the separable irreducible locus. The compact division support and openness of that locus ensure such a cut exists. No prescribed value at a scalar on the matrix side is required.

## 3. Proposed global consequence

Let $E/F$ be any CM pair and $D/E$ a central **division** algebra of odd prime degree $n$ with definite unitary involution at all real places. Put $G=U(D,*)$ and $H=U_{E/F}(I_n)$, on full unitary groups. The nonempty division set $S$ on the base consists entirely of split places: at a fixed place the invariant is its own negative, hence zero. Each nonzero local invariant has denominator $n$. Away from $S$ identify the groups by similarity; odd dimension permits adjustment of determinant class, and at infinity both are compact. Use compatible pure labels on $H$, with the space $(-1)^{(n-1)/2}I_n$ giving positive signed determinant at all finite nonsplit places.

On the stated inputs the proposed discrete spectrum consists of:

1. Reduced-norm characters from the norm-one torus, each once.
2. Simple conjugate-orthogonal cuspidal blocks $\Pi$ of degree $n$ over $E$, with compact-compatible regular integral angular weights and **discrete** local GL parameter at every division place. Use local Jacquet–Langlands there, the compact member at each real place, and the positive-space tempered packet elsewhere. Every such restricted tensor occurs once.

Here the compact-compatible exponents are $a$ in $(z/\bar z)^a$, distinct integers at each oriented complex place. The discrete local test is irreducible Weil of dimension $n$, or a character times the Deligne block of size $n$. This test belongs to the simple row only.

**Trace comparison.** For clarity the steps importing [§§3.2–3.3 of the cubic argument](FIELD-CUT-UNITARY-BOUNDARY.md) are as follows.

* Both quotients are compact. A contributing nonscalar rational element on either side generates a field $L/E$ of degree $n$, a field at every chosen division projection. For $H$ this follows from §2 and a single such projection; for $G$ from primality. The involution gives $L=L_0E$ with $L_0$ totally real since the element has unit-modulus conjugates.
* $L$ splits the algebra by its local degrees. As in the cubic argument, for an embedding Skolem–Noether and Hilbert 90 supply a Hermitian intertwiner $b$, adjustable to positivity by weak approximation in $L_0$. If $t=\mathrm{Nrd}(b)$, then $\mathrm{Nrd}(bt)=t^{n+1}$ is a norm, **the only change to the determinant exponent**. Local Hermitian isometry and local reduced-norm surjectivity give points on the isometry torsor with prescribed norm. The Hasse principle for the simply connected special unitary group gives the global isometry.
* The rational classes of a given polynomial are parametrized, after a reference choice, by totally positive $a\in L_0^\times/N_{L/L_0}L^\times$ whose norm to $F$ is a norm from $E$. At almost all places the two integral embeddings agree up to unitary conjugation by the unramified lattice argument in §3.2. The local differences at each nonsplit place sum to zero in quadratic invariant bits by the determinant constraint. Relative Brauer reciprocity patches them uniquely, aligning the two reference choices. The common centralizer torus is $\mathrm{Res}_{L_0/F}U_1(L/L_0)$. With common torus measures the nonscalar terms match.
* At a fresh split place vary the test in the spherical algebra of determinant valuation zero. The remaining scalar discrepancy is a constant times evaluation at the identity. At fixed other levels and archimedean types only finitely many spherical lines occur, so a nonzero spherical test annihilates all of them by linear algebra. Convolve its adjoint with itself to force the discrepancy to vanish. Thus the whole traces agree, without a global volume assumption.

**Spectral extraction.** The inputs on the matrix form are [Chen–Zou, Theorems 2.1, 2.6 and 7.7](https://ems.press/content/serial-article-files/51452?nt=1#page=55) with their quasi-split dependencies. The global Witt index is zero. At split places use the evaluated GL member by type-II theta comparison as in the cubic note. We use the [compact refinement](FIELD-CUT-COMPACT-REFINEMENT.md) for necessity of the regular infinity lists. In particular each bare block is regular cohomological after the parity twist of [Higher Unitary §3](FIELD-CUT-HIGHER-UNITARY.md), so its finite localizations are tempered by [Caraiani](https://arxiv.org/pdf/1010.2188).

At a division projection decompose each bare tempered GL localization into unitary discrete factors $\sigma$. An Arthur length $d$ on such a factor evaluates to the local Speh quotient $u(\sigma,d)$. The product of these unitary quotients is irreducible by the [GL unitary classification recalled in Badulescu, p. 11](https://arxiv.org/pdf/0704.2920#page=11), and has the evaluated data by GL Langlands classification. If there is more than one factor it is proper induction and its elliptic character vanishes. With one factor, $\dim(\sigma)d=n$ forces either a discrete single block or the length-$n$ string on a line. The latter is a determinant character, which gives precisely the global character by strong approximation on the derived matrix-form group off a split place.

The ordinary local JL sign for discrete series is $(-1)^{n-1}=+1$. Determinant characters transfer directly by reduced norm on the common regular elements. Separation at fixed level by independent Hecke characters of the simple modules, as in [the cubic note §4](FIELD-CUT-UNITARY-BOUNDARY.md), now gives the proposed list. For the simple global block the component quotient is trivial, hence no cross-place sign condition remains. This is not a statement about the full ordinary JL image of a global character.

**Arithmetic reading.** Under conventional two-way GL matching in degree $n$ over $E$, with irreducibility and labelled infinity as in the cubic note, test a geometric irreducible for conjugate self-duality, distinct labelled integral weights and the indicated WD discreteness at $S$. The individual angular characters force plus parity at a real place. The resulting regular cohomological match supplies full WD by the GL comparison, twisting back from the cohomological normalization by the integral power $(n-1)/2$. The other allowed semisimple support is $\bigoplus_{j=-(n-1)/2}^{(n-1)/2} y e^j$ for a conjugate-inverse geometric line $y$, with $e$ cyclotomic. This restriction formulation does not by itself settle comparison for arbitrary enhanced packets.

## 4. Limits and checks

The local logarithm identity survives composite $n$. The global sieve need not: primary polynomials $Q^m$ of nonlinear degree and $m>1$ may occur, a global division algebra may have intermediate local indices, and a single Speh factor can now have two nontrivial dimensions. These are substantive changes. Nothing here proves a statement for noncompact forms or claims precedence over the classical literature.

~~~python
from fractions import Fraction
from math import comb
# For fixed flag compositions of lengths a,b on two nonzero blocks,
# count all interleavings allowing simultaneous steps.
for a in range(1,13):
    for b in range(1,13):
        coeff = sum(Fraction((-1)**(h-1),h)*comb(h,a)*comb(a,a+b-h)
                    for h in range(max(a,b),a+b+1))
        assert coeff == 0
~~~
