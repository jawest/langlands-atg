# Replaying the Gaussian quintic rank certificate

## Decision

I accept the seven exact matrix ranks in [403 Compute §5][compute]. I ran the complete embedded program with assertions enabled, then rebuilt the matrices with changed flag representatives and the conjugate prime, and checked the ranks and invariant kernels by integer row reduction at a different prime. Both runs finished successfully.

The resulting **division incidence rank is 402** using the stated compact trace comparison and dyadic building identification. No direct enumeration of division vertices or of the entries of the incidence matrix was performed. Under the additional packet and local-global inputs of [403 Supports][supports] and [Ratio Test][ratio], **one of the 402 standard noncharacter supports doubles**. Its unitary-normalized standard Weil–Deligne Frobenius polynomial at $1+i$ is
$$
             (t-1)(t+1)^2(t^2+\tfrac32t+1).
$$
This identifies it within the specified level. The computation does not identify a global representation uniquely among arbitrary levels by a single local polynomial. It also does not prove the classification or the forward Galois comparison.

## 1. Execution record

The source was the Python block of [the pinned file][compute] at revision 79f757ce0a4914a7cdd1a20d4464e58dc18a74cd. For identification, removing surrounding whitespace and appending one LF gives 8403 UTF-8 bytes with SHA-256
~~~text
ba1c35c2c83f51158ab1b57216b0e6ebb7bb016c07fdc00bca97674e60673749
~~~
I reviewed the full program before running it. It uses array arithmetic, finite group and flag enumeration, QR for a pivot proposal, modular inversion and a sparse lift. There is no data download, dynamic evaluation, subprocess, file operation or installation in the code. The work queues enumerate finite sets. The largest dense matrix is $2133$ square. The variable p is first a Gaussian uniformizer and later an integer modulus. The code builds all matrices **before** changing it. Calling the lattice routines again after certification without restoring it is unsafe mathematically.

I used Python 3.12.16, NumPy 2.3.5, SciPy 1.17.0, with OPENBLAS_NUM_THREADS and OMP_NUM_THREADS set to 1. The original run used $p=1000003$ for every block. Here $n$ is the orbit count, $r$ the exact rank, $k$ the lift count, $v$ the trace of $H$ on the kernel. The last column is from the independent reduction modulo $999983$ and is the trace of the square of that kernel action, as a residue.

| blocks | weight | $n$ | $r$ | nullity | $k$ | tr $R$ | tr $R^2$ | $v$ | second residue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|5|5|2|1|1|1|225|50625|5|25|
|14|−5|10|5|5|3|567|87885|1|213|
|23|−5|25|15|10|6|857|104353|−22|514|
|113|5|70|43|27|13|2015|200429|−69|1267|
|122|5|149|105|44|30|3377|266277|−140|2108|
|1112|−5|532|411|121|108|10507|670829|−419|5441|
|11111|1|2133|1812|321|453|37715|2017685|−1191|13961|

The exact output combined in the order dimension, nullity, first and second moments of $R$, kernel trace of $H$ was
~~~text
[403 1 6145 289005 -11]
~~~
The independent modular output in the order dimension, rank, nullity, kernel traces of $H^j$ for $1\le j\le4$ was
~~~text
[403 402 1 999972 121 998652 14641]
~~~
The last four entries are precisely the residues of $(-11)^j$. Signed matrix ranks alone would have no transfer justification. The trace argument in §5 is essential.

## 2. Exact arithmetic audit

For a matrix $M=R$ let $I$ be the proposed pivot set, $J$ its complement, $A=M_{II}$, $B=M_{IJ}$. The numerical QR ordering carries no proof burden. A checked right inverse $AX=1\bmod p$ proves rank at least $r$. The recursive block inverse does not guarantee a pivotable leading block, but a failed choice cannot certify a false rank. The first prime worked throughout.

With $C_0=M_{:,J}$, the program forms $U_i=X(C_i)_{I,:}\bmod p$ and verifies exactly
$$
       C_i=M_{:,I}U_i+pC_{i+1}.
$$
Consequently each complementary column is a combination of pivot columns modulo $p^k$. Every one-row, one-column border of $A$ is divisible by $p^k$. The product of squared full-row norms on $I$ times the maximum squared row norm on $J$ bounds the square of every such determinant by Hadamard. The stopping inequality is strict, with both sides computed as Python integers. Hence every border vanishes over $\mathbf Z$. The Schur complement over $\mathbf Q$ vanishes and proves the upper bound. A rank computed modulo a second prime is a control on this proof, not an independent proof of the upper bound.

Binary64 here is an integer carrier. All reduced dot products, including absolute partial sums, are bounded by $2133(1000003)^2$ plus small corrections, below $2^{52}$. Even at that scale the quotient in a floor reduction is below $2^{31}$ up to harmless small terms, with half-ulp below $1/p$. A nonintegral rational quotient has distance at least $1/p$ from the nearest integer, and exact integer quotients are representable. In the lift, $|C_i|\le225$ entrywise by induction from the nonnegative row sum. Multiplication back checks divisibility in all rows. The computations require standard binary64 products and sums, with no low-precision replacement. Lattice data are dyadic, with small denominators from the displayed bases and the inclusion $\pi gL_t\subset L_o$. Indeed $g=\pi^{-1}B_o C B_t^{-1}$ with integral $C$ and both outside basis matrices half-integral. One extra generator or a product of two accepted neighbors still gives small exact entries. Unitarity bounds their complex absolute values. The inverse guesses for the bases and Gram matrices are checked by multiplication.

Kernel coordinates modulo $p$ give the matrix $H_{JJ}-H_{JI}XB$ provided $H$ preserves the kernel. Commutation follows from the spherical algebra and was also checked over the integers on every rebuilt matrix. Invertibility at $p$ and the exact rank identify the reduced kernel with the reduction of the localized rational kernel. The integral kernel lattice is stable and its trace is an integer. All eigenvalues have modulus at most 30 by the row sum, so $30\cdot321<p/2$ makes the centered lift unique.

## 3. Arithmetic input to the matrices

Let $E=\mathbf Q(i)$, $w=(2+i)$, and $\pi=1+i$. For the real quintic subfield of the eleventh cyclotomic field, fifth powering has order five. The cyclic algebra over $E$ with this generator and parameter $(2+i)/(2-i)$ has the two nonzero opposite invariants at 5 by valuations. At 11 the residue parameter is in a circle of order 12, hence a fifth power and so lifts by Hensel. Other unramified units are norms. Conjugating the coefficients and inverting the cyclic generator gives the positive involution by the unitary cyclic shift model. Away from 5 the odd-dimensional local Hermitian similarity class is unique. The fixed comparison uses the specified standard lattice stabilizers, not an arbitrary compact open.

**Matrix genus.** The second basis in the program is the Gaussian line plus the real $D_8$ lattice enlarged by the half-vector coset, with complex structure given by paired rotations. The first four basis vectors generate that lattice since $\bar\pi r$ is the four-coordinate ones vector and $4e_4$ belongs to the span. It has minimum two on this summand and lies in the standard genus by odd unimodular splitting at 2 and equality away from 2. See [the spectral audit §6.1][audit]. Here is a short check of the group bound used to prove completeness. An isometry commuting with the rotation $J$ has at most 240 choices for the image of a root, and its partner is then prescribed. Fixing the pair, taken as $e_1-e_2,e_1+e_2$ in real coordinates, leaves a $D_6$ signed permutation commuting with three paired rotations. This has at most $4^3 3!=384$ choices, and preserving the half-vector coset cuts by two (one quarter turn interchanges the cosets). Thus the Gaussian $E_8$ factor has order at most $240\cdot192=46080$. The line is intrinsic. The standard lattice has order $4^5 5!=122880$ by its norm-one vectors.

The code checks the generators on the bases and enumerates projective images of orders 30720 and 46080. Since $\mu_4$ reduces to all scalar units, adjoining it attains both upper bounds, including $4\cdot46080$ on the second lattice. No claim of a free action on flags is needed. The sum of reciprocal orders is $1/73728$. Independently, the genus mass from [Jürgens–Zimmermann, (5), Corollary 4.3][mass] is
$$
 2^{-5}\cdot\tfrac12\cdot\tfrac1{12}\cdot\tfrac12\cdot\tfrac1{120}\cdot\tfrac52
 =1/73728.
$$
This exhausts the genus. In particular a missing matrix class cannot explain a small nullity.

**Division stabilizers.** Every rational stabilizer at the two full levels is finite by compactness. A torsion element of order $m$ would generate $E(\zeta_m)$ of degree dividing five over $E$. For $4\nmid m$ the degree is $\phi(m)$ and otherwise it is $\phi(m)/2$, even for multiples of four larger than four. Thus only the four scalar units occur, at both levels. This step is specific to the division group. The matrix group uses reciprocal stabilizer weights.

## 4. Neighbors, weights and the dyadic building

In the affine coordinates of [Yang §2.4, (2.8), Proposition 2.19][yang] the best valuation of a trace-one element of $\mathbf Q_2(i)$ is $-1/2$, from $(1+bi)/2$ with $b$ an odd unit. In an integral Witt basis of the odd lattice, even norms cut out divisibility of the middle coordinate by $\pi$. This sublattice is $\pi\Lambda_2$ in Yang's notation. Its dual quotient is cyclic of length two, so the intermediate lattice is unique. Its full isometry stabilizer equals the original one. A chain shift is excluded by volume. This checks the vertex convention at the wild prime. Similarity multipliers are norms by the odd determinant, so the reduced action is unchanged in passing to isometries.

As in [Ratio Test §1][ratio], doubling coordinates gives the $\widetilde C_2$ walls $x_i\pm x_j\in\mathbf Z$, $2x_i\in\mathbf Z$. Translation by $(k,0)$ has gallery index $(q_0q_2q_1^2)^k$. A sufficiently small split-by-weight exponential lattice inside a chamber stabilizer bounds this index above by a fixed constant times $2^{4k}$, by intersecting with its translate. The contracting entries consist of three extension-field coordinates scaled by uniformizers up to units and one base-field coordinate scaled by 2. Thickness gives all $q_i\ge2$, forcing equality. Thus [Parkinson, Proposition 1.5 and (1.8)][park] give the sphere sizes $15,30,120$ at $\omega=(1/2,1/2),(1,0),(1,1)$. Only the latter two nonzero even displacements occur in the square of incidence. The midpoint is unique at $(1,1)$ by equality in the metric triangle inequality. The diagonal has 15 choices and the other coefficient is $(225-15-120)/30=3$. Equal volumes and the scalar stabilizers give $D^*D=D^tD=15I+3H+T_{11}$ on the division quotient.

For the matrix computation, integrality of $C=\pi B_o^{-1}gB_t$ bounds the two lattices in both directions by duality. The mod-2 column span of $C$ then specifies the entire neighbor, since $(2)=(\pi^2)$. The real block matrix in the code includes the $i$ multiples. Binary row reduction on its encoded columns gives a canonical span key. XOR of the two halves reduces modulo $\pi$ and counts the number of negative elementary exponents by rank. The Cartan pairs occur with opposite exponents by the self-dual Witt decomposition [Dyadic audit §1][dyad]. Thus the retained distances are exactly the intended two. The observed target counts were
$$
 H:\begin{pmatrix}20&10\\15&15\end{pmatrix},\qquad
 T_{11}:\begin{pmatrix}60&60\\90&30\end{pmatrix}.
$$
They exhaust the spheres by cardinality. Deduplicating at this stage is proper because the keys are actual lattices. After quotienting by rational isometries all edge repetitions must be retained.

At $w$ reduction uses $i=3$, with $64^{-1}=4$ modulo 5. The incoming flag is in ambient coordinates and the identifying map from $gL_t$ to $L_t$ is $g^*$. For the prefix tree, the pivot representatives are reduced column echelon bases completed by the complementary coordinate vectors. A nonzero normalized exterior square identifies a plane. Each key is below $5^{10}<10^7$, so the parent offset is safe. A representative $ub$ maps the standard initial subspace to the requested one, and its inverse transports the remaining flag to the quotient. Repeated images of stabilizers in that quotient count the original stabilizer with its kernel. In particular the reciprocal weights scaled by $92160=\mathrm{lcm}(30720,46080)$ are correct. Both runs verified detailed balance and row sums.

**Negative control executed.** I substituted $g$ for $g^*$ in the original construction and counted ordered entries failing weighted symmetry before the assertions. For blocks 14 there were 28 failures for $H$ and 52 for $R$, and for 23 there were 92 and 200. Thus the weighting check detects a real direction error.

## 5. Why the signed calculation transfers

The necessary comparison is the ordinary compact trace identity for the **unit** at the division place, not a comparison of individual packets. I checked its argument against [the spectral audit §§2–3][audit] and [Cohen, §8, in particular Propositions 8.6, 8.9, 8.11–12][cohen]. Here are the essential normalizations and arithmetic qualifications.

* Give each maximal compact at 5 volume one. The transferred class function on $\mathrm{GL}_5(\mathbf Z_5)$ inflated from the residue group is the sum of permutation characters on flags, one per ordered composition of length $h$ with coefficient $5(-1)^{h-1}/h$. In Cohen (8.1) put $d=5$, $d-|I|=h$. The factor five is essential. An elliptic unit generating a field of ramification index $e$ gives division orbital integral $5/e$ for field units of volume one. The pointed lattice chains on the matrix side give $h$ pointings per simplex, with division by $e$ from the compact centralizer modulo homotheties. The fixed subcomplex is contractible by convexity, finite by bounding stable lattices by the conductor of the generated order, and type-preserving. Its Euler characteristic gives the same $5/e$.
* Noncentral singular semisimple terms cannot simply be discarded in the global trace. For two coprime primary blocks the constant term vanishes. Taking unipotent invariants of a finite flag permutation representation counts orbits indexed by intersection and quotient flags. Their steps advance one flag or both, since adapted lifts can be cleared by one shear. Thus the mixed coefficient is that of $\log(1+Z+W+ZW)=\log(1+Z)+\log(1+W)$ in the two induction rings of flags. Compact support makes the radical average the finite one for integral invertible blocks. The radical change of variables is invertible for coprime actions, so orbital integrals vanish. A semisimple single-primary polynomial of degree five is elliptic or scalar.
* In the compact rational trace sum, contributing nonscalars therefore generate marked degree-five fields $P/E$, irreducible at $w$ and its conjugate, with real fixed field $P_0$ under inversion of the marked unitary generator. Local degrees split the division algebra. For the involution-preserving embedding step, adjust a symmetric intertwiner on its eigenlines by signs from $P_0$ via weak approximation, then multiply by its positive reduced norm $t$ to make the determinant $t^6$ a norm. The fixed-determinant congruence torsor has local points by Hermitian classification and surjectivity of split reduced norms, and a rational point by the simply connected Hasse principle. See also [Prasad–Rapinchuk, Lemma 4.3][pr]. The rational orbit ambiguity is the same on both sides, namely positive classes in $P_0^\times/N_{P/P_0}P^\times$ with base norm a norm from $E$. Local bits sum to zero at each rational place by corestriction. Conversely such finite arrays globalize by Brauer reciprocity and the quadratic Hasse norm theorem. There is one orbit at 5. Away from 5 references can be aligned by these arrays, since almost everywhere self-dual ideals have trace forms differing by a unit norm. The marked torus centralizers then have identical quotient volumes. This is the rational-orbit step a local transfer alone would miss.
* Scalars can be checked directly by mass. The flag character at the identity is the number of flags. The signed sum of these numbers is $7428096=\prod_{j=1}^4(5^j-1)$. This is also the division to matrix mass ratio by inner invariance of [Kottwitz's Tamagawa numbers][kot]. Indeed the maximal order has reduced trace discriminant valuation 20 (four nonzero unramified grades paired with opposite grades by 5), hence additive volume $5^{-10}$ relative to the matrix order. Its unit fraction is $1-5^{-5}$ against $\prod_{j=1}^5(1-5^{-j})$ for matrices. Inner transport preserves the top differential. The ratio gives division mass $403/4$. Since all supported scalar units have the same transferred value at 5, this verifies their contribution for every common dyadic polynomial test. This check does not use the rank output to set the scalar factor.

The flag characters are the compact conjugation averages of normalized parahoric projectors. Reordering adjacent block sizes does not change the character, by annihilator duality on the intervening quotient and similarity to the transpose. Grouping the compositions gives exactly the table weights. As an independent scalar check, the flag counts per lattice in table order were
$$
 1,\ 781,\ 20306,\ 121836,\ 629486,\ 3776916,\ 22661496 .
$$
They follow from the Gaussian multinomial and were checked against the orbit sizes in the second run.

On each space $R$ is self-adjoint for the positive mass pairing, and it commutes with $H$. Interpolate one polynomial on the union of the eight finite spectra that is one at zero and zero at every nonzero eigenvalue. Its trace and that of its product with $H$ transfer. This proves the weighted nullity and trace identities in characteristic zero. In particular the rank conclusion uses neither modular subtraction of estimates nor an assumption that the division representation is multiplicity-free. The excess $6145-15\cdot403=100$ counts ordered repeated incidences and would be lost for a Boolean matrix.

## 6. What the line tells us

The constant has $R=225$, so the kernel is nonconstant. It is one-dimensional and the trace calculation forces $H=-11$ and $T_{11}=18$. Use $x=z_1+z_1^{-1}$ and $y=z_2+z_2^{-1}$ in the normalized unramified induction. In [Parkinson (1.8)][park], the order-two stabilizer of $(1,0)$ gives a leading coefficient for the unnormalized sphere of
$$
           \frac{30}{4(1+1/2+1/4+1/8)}=4 .
$$
Only the constant term remains. At $(z_1,z_2)=(4,2)$ the row sum is 30, giving $H=4(x+y)+3$. The minuscule orbit of $\omega$ has no lower dominant exponent in its coset and coefficient $\sqrt8$ for the sum operator. Squaring gives $R=8(2+x)(2+y)$. Thus $\{x,y\}=\{-2,-3/2\}$. This rules out four negative lines independently of the packet calculation. As a normalization check, multiplying all five roots by 4 gives the integral polynomial $(t-4)(t+4)^2(t^2+6t+16)$. This last polynomial uses a different scale.

Here is the precise extra interpretation. Retain [the spectral audit §§4–6][audit], [the arithmetic audit §§1–3][galois] and [Ratio Test §§2–3][ratio], including the matrix generic classification with its stated dependencies ([Chen–Zou, Theorems 2.1, 2.6][cz]), the individual division comparison, temperedness and forward local-global compatibility. The minuscule spherical calculation uses the two-type algebra with integral exponents on a single type. Its boundary normalization is $2^{-2a_1-a_2}$ for upper diagonal valuations $a_i$, the square root of the modulus, so the $z_i$ are unitary parameters up to inversion. With [Chen–Zou local Theorems 2.5.1 and 2.5.3][local], restriction to $W_E$ locally gives the unramified multiset $1,z_1,z_1^{-1},z_2,z_2^{-1}$ and zero monodromy. At coefficient prime 2 this statement concerns the compatible WD parameter. It does not give the polynomial of an arbitrary lift of Frobenius acting directly on a 2-adic representation.

Under those inputs the 402 noncharacter standard lines have distinct arithmetic supports. The split place over 5 has a discrete inverse JL component, the infinite member is fixed, and the odd inert unramified places have only the positive good line. At the ramified dyadic place the positive and negative unramified signs both have good parity because base valuations double. The reduced local character group gains one bit when the negative line occurs. The reduced global component group is trivial on these simple supports. Thus precisely the kernel support has two tensors. The opposite level sees the second because every mixed sphere is generated by incidence times the even algebra. Indeed multiplication by the orbit sum at $\omega$ on dominant integral orbit sums has nonzero leading term at $\lambda+\omega$ and lower dominant terms, exhausting the half-integral coset by triangularity. If incidence kills a standard line all mixed coefficients vanish, excluding an opposite fixed vector in the same irreducible by cyclicity. This step rules out merely orthogonal fixed lines. The union therefore has 403 distinct noncharacters plus the constant.

The standard kernel line is preserved by complex conjugation of functions, so its irreducible constituent is self-contragredient. Its central character is trivial by the one-class Gaussian norm-one torus and trivial real type. The division valuation character at 5 therefore has fifth power and square both one, hence is trivial. This does not prove that an arbitrary global parameter with the displayed dyadic polynomial is self-dual.

## 7. Independent control for reproduction

I reused the lattice and orbit routines, so this checks them by a changed realization, not an independent implementation of the entire building. In the source block [§5][compute] keep the prefix through the definition of compute. In mod5 change the imaginary multiplier from 3 to 2, replacing the chosen projection by its conjugate. On flags this is compatible with duality and reversed block order, whose character is unchanged by §5. In tree use zip(A[::-1],labels[::-1]) in place of zip(A,labels). Before the return of compute insert
~~~python
    assert all(92160%len(G)==0 for o,f,G in nodes)
    for o in range(2):
        assert sum(len(groups[o])//len(G) for t,f,G in nodes if t==o)==flagcount(part)
~~~
Replace everything after compute by the following executed control. It makes no rank prediction, forms a basis $U$ with identity free-coordinate minor, and checks both $RU=0$ and $HU=UL$ explicitly. Products on 64-bit integers are bounded by $2133q^2<2^{63}$, with small additional subtraction terms. The four traces use modular powers of the kernel action. The original Hadamard lift remains the exact upper certificate.
~~~python
from math import prod
from scipy.sparse import csr_matrix
def flagcount(part):
    def f(n):return prod(5**j-1 for j in range(1,n+1))
    return f(5)//prod(f(d) for d in part)
q=999983
assert all(q%k for k in range(2,1000))
def control(A,H):
    n=len(A)
    R=csr_matrix(A);T=csr_matrix(H)
    assert (R@T-T@R).nnz==0
    C=A[::-1,::-1].copy()
    piv=[];l=0
    for j in range(n):
        ix=N.flatnonzero(C[l:,j])
        if not ix.size:continue
        k=l+ix[0];C[[l,k]]=C[[k,l]]
        C[l,j:]=C[l,j:]*pow(int(C[l,j]),-1,q)%q
        rows=N.flatnonzero(C[:,j]);rows=rows[rows!=l]
        C[rows,j:]=(C[rows,j:]-C[rows,j,None]*C[l,j:])%q
        piv.append(j);l+=1
    J=sorted(set(range(n))-set(piv))
    U=N.zeros((n,len(J)),dtype=N.int64); U[J]=N.eye(len(J),dtype=N.int64);U[piv]=-C[:l,J]
    U=U[::-1].copy();assert not ((R@U)%q).any()
    V=(T@U)%q;L=V[::-1][J]
    assert not ((csr_matrix(U)@L-V)%q).any()
    Z=L.copy();tr=[]
    for _ in range(4):
        tr.append(int(N.trace(Z))%q)
        Z=(Z@L)%q
    print("replay",n,l,len(J),tr,flush=True)
    return N.array([n,l,len(J)]+tr)
tot=0
for part,w in zip([(5,),(1,4),(2,3),(1,1,3),(1,2,2),(1,1,1,2),(1,1,1,1,1)],[5,-5,-5,5,5,-5,1]):
    print("flags",flagcount(part))
    tot=tot+w*control(*compute(part))
print("combined",tot%q)
~~~

[compute]: https://github.com/jawest/langlands-atg/blob/79f757ce0a4914a7cdd1a20d4464e58dc18a74cd/research/reductive-reciprocity/FIELD-CUT-U5-403-COMPUTE.md
[supports]: https://github.com/jawest/langlands-atg/blob/79f757ce0a4914a7cdd1a20d4464e58dc18a74cd/research/reductive-reciprocity/FIELD-CUT-U5-403-SUPPORTS.md
[ratio]: https://github.com/jawest/langlands-atg/blob/79f757ce0a4914a7cdd1a20d4464e58dc18a74cd/research/reductive-reciprocity/FIELD-CUT-U5-RATIO-TEST.md
[dyad]: https://github.com/jawest/langlands-atg/blob/79f757ce0a4914a7cdd1a20d4464e58dc18a74cd/research/reductive-reciprocity/FIELD-CUT-U5-DYADIC-AUDIT.md
[audit]: https://github.com/jawest/langlands-atg/blob/79f757ce0a4914a7cdd1a20d4464e58dc18a74cd/research/reductive-reciprocity/FIELD-CUT-U5-SPECTRAL-REFEREE.md
[galois]: https://github.com/jawest/langlands-atg/blob/79f757ce0a4914a7cdd1a20d4464e58dc18a74cd/research/reductive-reciprocity/FIELD-CUT-U5-ARITHMETIC-REFEREE.md
[yang]: https://arxiv.org/pdf/2406.16774#page=11
[park]: https://arxiv.org/pdf/math/0604058#page=8
[cohen]: https://www.cambridge.org/core/services/aop-cambridge-core/content/view/701F58A4E45B1986A4CF2EC8DF09097F/S0008414X00055346a.pdf/transfer-of-representations-and-orbital-integrals-for-inner-forms-of-gln.pdf#page=24
[mass]: https://arxiv.org/pdf/1512.03297#page=15
[kot]: https://annals.math.princeton.edu/1988/127-3/p05
[pr]: https://arxiv.org/pdf/0806.0596#page=16
[cz]: https://ems.press/content/serial-article-files/51452?nt=1
[local]: https://arxiv.org/pdf/2008.01771#page=5
