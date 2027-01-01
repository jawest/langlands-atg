# The global unit transfer for the Gaussian quintic

## Decision and precise comparison

The compact trace identity used in [Compute, lines 14–48][C] holds unconditionally, with the seven signs and coefficients printed there. Its proof requires neither a packet classification nor any arithmetic correspondence. This audit concerns the global comparison. It does not certify the seven large matrix computations or derive the dyadic building model from scratch.

Write $E=\mathbf Q(i)$, $M=\mathbf Q(\zeta_{11})^+$, $p=2+i$, $w=(p)$ and
$$
 A=(ME/E,\sigma,p/\bar p),\qquad ux=\sigma(x)u,\quad u^5=p/\bar p.
$$
Here $\sigma$ is fifth powering on the cyclotomic factor. Use conjugation over $M$ and $u^*=u^{-1}$. Put $G=U(A,*)$, $B=U(I_5)$, with **isometries** on both sides. At 5 project to $w$, obtaining $A_w^\times$ and $\mathrm{GL}_5(\mathbf Q_5)$. Give $\mathcal O_{A_w}^\times$ and $K=\mathrm{GL}_5(\mathbf Z_5)$ volume one separately. Identify the groups off 5 as below with common measures. At infinity use probability and the constant projector. At all other finite places except 2 take the standard Gaussian stabilizer projectors. For a composition $\alpha$ of five let $J_\alpha\subset K$ be the inverse image of its flag parabolic. Let $J$ be the full standard lattice stabilizer at 2, of volume one.

**Theorem.** On the division class space with units at 5 and the matrix class spaces with $J_\alpha$ at 5, all at $J$ at 2, for every element $h$ of the dyadic $J$-bi-invariant compact Hecke algebra,
$$
 \mathrm{Tr}_G(h)=
 5\mathrm{Tr}_{5}(h)-5\mathrm{Tr}_{14}(h)-5\mathrm{Tr}_{23}(h)
 +5\mathrm{Tr}_{113}(h)+5\mathrm{Tr}_{122}(h)
 -5\mathrm{Tr}_{1112}(h)+\mathrm{Tr}_{11111}(h).       \tag{1}
$$
Subscripts on the right denote block sizes. These are ordinary linear traces on **all** classes. The identity holds for arbitrary common finite tests off 5 as well, with projections and measures adjusted accordingly. In particular it works at the other special level. There is no termwise correspondence of individual classes, and an individual flag projector is generally not a transfer of the division unit.

The proof below checks the argument of [Spectral audit, §§1–3][S]. Two useful simplifications are an elementary deletion proof for the pointed-chain Euler sum and elimination of the scalar discrepancy within the very dyadic algebra in (1). The latter even works using powers of a single nonnegative sphere operator with unbounded propagation of its powers.

## 1. Local normalization at 5

The order of 5 in $(\mathbf Z/11)^\times/\{\pm1\}$ is five. The valuations $1,-1$ of the parameter at $w,\bar w$ give local index five and hence global division. At 11 the residue of the parameter belongs to a group of order 12, hence is a fifth power, and lifts by Hensel. Other finite units away from these primes are norms in the unramified algebra. At infinity the diagonal embedding and unitary cyclic shift with wrap of modulus one realize the positive involution. Thus both real groups are compact. At every nonsplit finite place the underlying matrix involution comes from a Hermitian form similar to $I_5$ by odd dimension and determinant classification over a quadratic local extension (including residue characteristic two, cf. Jacobowitz, [*Hermitian forms over local fields*](https://doi.org/10.2307/2372982)). Use these isomorphisms, integral almost everywhere by the unramified unimodular classification, and the evident split identifications elsewhere off 5. Levels on $G$ are transported. This makes no assertion about a particular dyadic order of $A$.

For $V_\alpha$ the fixed-flag count of the reduction in $K$, extended by zero, set
$$
 f=\sum_{\alpha\vDash5}5(-1)^{\ell(\alpha)-1}V_\alpha/\ell(\alpha).
$$
With ordinary quotient orbital measures, the local statement is equality with the division-unit orbital integral on matching elliptic regular elements and zero on all nonscalar nonelliptic semisimple elements. Compare [Cohen, §8, Propositions 8.6, 8.9, 8.11–12, pp. 615–622][Co]. Proposition 8.6 pairs the Euler–Poincaré test with **one fifth** of the indicator. Here is a proof fixing all constants independently.

### Nonelliptic singular classes

For a proper two-block decomposition of dimensions $r,s$, averaging an inflated flag character along the finite upper radical gives the trace on radical invariants. The radical orbits of flags correspond to flags of intersections with the first block and images in the second, allowing stationary steps but no simultaneous stationary step. Indeed one shear subtracts the first coordinates of lifts of a successively adapted basis of the images. For each fixed pair of strict flags with $i,j>0$ steps, the possible interleavings are paths with increments $(1,0),(0,1),(1,1)$. Their total coefficient divided by five is
$$
 [X^iY^j]\log(1+X+Y+XY)=0.
$$
This proves the finite vanishing even for block actions with nonsemisimple reduction.

For the local upper radical $n(X)$, a contributing $\mathrm{diag}(a,b)n(X)\in K$ requires both diagonal blocks integral invertible by the determinant, and then exactly integral $X$. Thus the local constant term is zero. If a semisimple matrix has at least two primary factors, separate them into two coprime groups. The full centralizer lies inside the block Levi. Unfold the orbital integral in Levi–radical–compact coordinates modulo that centralizer. For each conjugated diagonal pair the radical substitution is $X\mapsto X-a^{-1}Xb$, invertible by coprimality. All Jacobians and Iwasawa factors are independent of $X$, and compact conjugations drop out. This proves vanishing with repeated eigenvalues inside either block. In degree five a single primary semisimple polynomial is either irreducible or scalar. A test on just the regular set would have missed, for example, $\mathrm{diag}(1,1,1,1,-1)$.

### Elliptic terms without a building fixed-point theorem

Let $P/\mathbf Q_5$ be the degree-five centralizer field, with ramification index $e$. Give $\mathcal O_P^\times$ volume one on both sides. Nonzero determinant valuation contributes zero. For a unit generator $\gamma$ of the field (as a field, with no order-generation requirement), the division integral is $5/e$: all conjugates are units, and $P^\times$ has reduced valuations $(5/e)\mathbf Z$ inside $\mathbf Z$.

On the matrix side $V_\alpha$ is the $K$-conjugation average of $1_{J_\alpha}/\mathrm{vol}(J_\alpha)$ by counting fixed cosets. Its integral counts fixed pointed periodic lattice chains of that type modulo $\mathbf Q_5^\times$, divided by $e$. Indeed each $P^\times$ orbit of actual fixed chains contributes the reciprocal volume of its stabilizer, by double-coset integration. On homothety classes the acting compact group $P^\times/\mathbf Q_5^\times$ has volume $e$ with base units of mass one. A stabilizer modulo homothety is the image of the actual stabilizer after removing a base scalar, with unchanged volume. This gives the asserted division by $e$.

The fixed lattice complex is finite. The order $\mathbf Z_5[\gamma]$ contains a conductor ideal, and a stable lattice lies between its $\mathcal O_P$-span and that ideal times the span. There are only $e$ possible spans up to base homothety. A fixed homothety class is fixed on the nose for any representative by the determinant valuation. Each simplex with $h$ vertices gives $h$ choices of beginning in the periodic chain over all compositions, even when the type repeats.

For completeness the Euler characteristic is one by the following deletion. Fix a stable origin $L_0$. Normalize every vertex to $L\subset L_0$, $L\not\subset5L_0$, and define depth as the least $d$ with $5^d L_0\subset L$. Normalized neighbors are comparable with $5L_{\rm larger}\subset L_{\rm smaller}$, by rescaling the adjacent pair. Pairwise adjacent vertices form a simplex by the chain definition. At maximum positive depth delete an inclusion-maximal vertex $L$ of that depth. Its link is a cone on
$$
 L'=L+5^{d-1}L_0.
$$
This is a strictly larger stable normalized vertex of smaller depth. Every still present larger neighbor has smaller depth and contains $L'$. Every smaller neighbor contains $5L'$ because it contains $5L$ and $5^dL_0$. These relations give adjacency to the cone point for every other neighbor. Deletion preserves Euler characteristic and ends at $L_0$. Hence the integral is $5/e$ as claimed. This covers bad reduction, including wild ramification. For example the unramified primitive residue generator gives five and a unit $1+\sqrt[5]{5}$ gives one.

## 2. The rational conjugacy issue

The compact quotient trace formula here follows by integrating the diagonal of the periodized kernel. Both groups are anisotropic by compact infinity, so their adelic quotients are compact by the anisotropic compactness criterion. For compact open finite levels and trivial infinity the operator factors through finite-dimensional spaces. A compact set of representatives and rational discreteness reduce the diagonal sum for a fixed support to finitely many rational elements before unfolding. Grouping by rational conjugacy gives for each $\gamma$
$$
 \mathrm{vol}\bigl(C_\gamma(\mathbf Q)\backslash C_\gamma(\mathbf A)\bigr)
 \int_{C_\gamma(\mathbf A)\backslash U(\mathbf A)} f_U(x^{-1}\gamma x)\,d\dot x,
 \qquad U=G,B.
$$
The centralizer measure is used inversely in the quotient integral. No stable conjugacy quotient occurs. Compact infinity makes every rational element semisimple. Scalar at one completion implies scalar globally by the faithful scalar extension of the center equations.

A noncentral division element generates a field of degree five over $E$ by the maximal subfield degree bound and divisibility. At $w$ the étale algebra stays a field since a division algebra contains no nontrivial idempotent. Conversely §1 discards all nonscalar matrix terms except those irreducible at $w$. Their marked polynomial defines $P=E[\gamma]$ with involution extending conjugation and taking $\gamma$ to $\gamma^{-1}$. At every complex embedding this is complex conjugation by unitarity. Hence $P=P_0 E$ for the totally real fixed quintic $P_0$. Both degrees at $w,\bar w$ are five, so $P$ kills the two Brauer invariants of $A$ and embeds by the maximal subfield theorem. It embeds in the matrix algebra by the regular representation.

### A common orbit parameterization

In either algebra with positive adjoint $\dagger$, for positive symmetric invertible $b$,
$$
 b=g^\dagger g \quad\Longleftrightarrow\quad
 \mathrm{Nrd}(b)\in N_{E/\mathbf Q}E^\times.
$$
Necessity is immediate. For sufficiency write the norm as $s\bar s$ and take $h$ of reduced norm $s$ by Hasse–Schilling–Maass since $E$ is totally imaginary. Apply [Prasad–Rapinchuk, Lemma 4.3 and the argument immediately preceding and following it, pp. 16–17 of the author version][PR] to $(h^\dagger)^{-1} b h^{-1}$, of reduced norm one and positive at the real place. This is exactly the simply connected Hasse step needed here. Equivalently the equations with determinant prescribed form an $SU$ torsor, locally trivial at finite places by the local simply connected theorem and at infinity by polar decomposition and unitary determinant adjustment. See the [published article][PRj].

For an algebra embedding, Skolem–Noether gives an intertwiner $y^\dagger b=b\bar y$ on $P$. Then $b^\dagger=bu$ for $u\bar u=1$ in $P$. Multiply $b$ by $z$ with $u=z/\bar z$ to make it symmetric. Its five real signs in the complex eigenbasis can be made positive by multiplication from $P_0^\times$ by weak approximation. If the resulting reduced norm is $t$, scale by $t$ to get norm $t^6$, a norm from $E$. The criterion gives an involution-preserving reference embedding by conjugation.

For such a reference the rational conjugacy classes are precisely
$$
 \{c\in P_0^{\times,+}:N_{P_0/\mathbf Q}c\in N_{E/\mathbf Q}E^\times\}
                   /N_{P/P_0}P^\times.
$$
Indeed $g\gamma g^{-1}$ is unitary precisely when $g^\dagger g$ centralizes $\gamma$, so use the criterion and divide out the right $P^\times$ ambiguity. Equal Gram matrices differ by left unitary multiplication. There is no automorphism quotient of the marked generator.

### Aligning the reference embeddings

Equality of the two abstract parameter sets is insufficient until their origins agree locally. At each finite $v\ne5$ the two references in the identified algebra differ by conjugation by an invertible element. Its Gram class gives a local relative norm class. The class is zero almost everywhere. Indeed outside finitely many places the marked generator generates the maximal étale order, both actions preserve the common self-dual lattice, and the algebra is unramified. Each lattice is a fractional ideal free of rank one over the local étale order. In integral generators its Hermitian form is $\mathrm{Tr}_{P/E}(c x\bar y)$ with $c$ a unit of the fixed algebra, by the unit trace different and self-duality. The ratio is a relative unit norm by unramified or split norm surjectivity. Thus the references are even integrally conjugate there. At infinity the class is zero by positivity. At 5 both split projections have a unique orbit for the given field polynomial.

Place a bit at each nonsplit completion of $P/P_0$ for the reference discrepancy. Their sum above **each** rational place is zero. Indeed the Gram determinant is a base norm, and the quadratic character of $E_v$ on the norm of each local factor is the character of its quadratic base change. Equivalently corestrict the cyclic algebra and add local invariants, with no residue-degree multiplier. By Brauer reciprocity the resulting finite array of invariants $0,1/2$ comes from one class on $P_0$, split by $P$, hence from $c\in P_0^\times/N_{P/P_0}P^\times$ by cyclic algebra theory. Its real bits make it totally positive. Its base norm is everywhere locally a norm and hence globally one by injectivity for the corresponding quadratic cyclic algebra over $\mathbf Q$. The class is unique by the same injectivity over $P_0$. These are the Albert–Brauer–Hasse–Noether sequence and norm compatibility of local reciprocity, see [Milne, *Class Field Theory*, III §3, Proposition 3.6][M1] and [IV §1(e), printed p. 130][M2] for the formulas.

Translate one reference by this admissible class. The origins now agree locally everywhere off 5. The parameterization is compatible with this translation since Gram factors in the transported field multiply. Consequently matching the same rational classes gives local conjugacy everywhere off 5, including at 2, even if the rational polynomial splits into several factors there. This is why no restriction on the dyadic powers is needed.

For each marked orbit the centralizer is literally the same torus $\mathrm{Res}_{P_0/\mathbf Q}U_{P/P_0}(1)$. Give it the same product measure in the two markings with integral units of mass one almost everywhere and the §1 measure at 5. The adelic quotient volumes coincide. Local conjugators identify these measures since they transport the generator. Almost everywhere the standard orbital integral is one by the same rank-one ideal argument (a stable self-dual ideal is carried to the standard one by a norm-one multiplier). Thus the unfolded nonscalar terms agree orbit by orbit. The scalar terms have **different** centralizers and must still be treated.

## 3. The scalar defect is impossible

Keep the levels of (1) and initially compare against $f$ rather than its flag expansion. A contributing central $z\in E^\times$, $z\bar z=1$, has unit valuations everywhere away from 2 by the levels including 5. The unique prime above 2 also has valuation zero by conjugation. Hence exactly the candidates $\mu_4$ remain and all belong to $J$. For every $h$ the trace difference is therefore
$$
 4\bigl(\mathrm{vol}[G]- f(1)\mathrm{vol}[B]\bigr)h(1).       \tag{2}
$$
Here $[U]=U(\mathbf Q)\backslash U(\mathbf A)$ and all levels defining the ambient measures have mass one, with $K$ at 5 on the matrix side. In particular there is no rationale for setting $f(1)=1$.

The two trace functionals on the left factor through finite-dimensional representations of the dyadic algebra. On the matrix side take invariants at 5 under the first principal kernel, since $f$ is bi-invariant there. The algebra is infinite dimensional because the local group is noncompact and $J$ compact open. Take nonzero $a$ annihilating both spaces. Then $a^*\star a$ (adjoint followed by convolution) annihilates them too, whereas its value at one is $\|a\|_2^2>0$. Thus (2) vanishes identically.

In fact if working only with powers of the first sphere sum, its convolution powers are linearly independent on the building. An apartment ray gives displacement $(m,0)$ in $m$ steps, unreachable in fewer steps by the metric bound. Nonnegative coefficients rule out cancellation. A common annihilating polynomial of the two finite operators followed by its adjoint therefore already suffices. This avoids any need to know the desired rank in advance. For arbitrary other finite tests one can instead vary a fresh good split spherical place within determinant valuation zero. The infinitely many exponents $(j,0,0,0,-j)$ give an infinite-dimensional star algebra there. Any surviving scalar at that place is a unit, so the difference again has the form constant times evaluation at one. The same argument applies and one returns to the original unit. Alternatively (2) has already determined the volume ratio, and at 5 the scalar values match in precisely that ratio on every scalar, zero for nonunits.

### Numerical measure controls

For $\alpha$ of length $h$, the index $[K:J_\alpha]$ is $A_5/\prod A_{\alpha_i}$ with $A_r=\prod_{i=1}^r(5^i-1)$. The composition weight times its permutation count gives the following exact check.

|blocks|5|14|23|113|122|1112|11111|
|---|---:|---:|---:|---:|---:|---:|---:|
|weight|5|−5|−5|5|5|−5|1|
|index|1|781|20306|121836|629486|3776916|22661496|

The dot product gives $f(1)=7\,428\,096=4\cdot24\cdot124\cdot624$. The weights sum to one as required by integration against the trivial representation. Dividing the function by five fails that test and would give $403/5$ for a class number using the proposed data. For the two matrix stabilizers of orders $122880,184320$ the matrix mass is $1/73728$, so (2) gives division mass $403/4$. This last check uses the separate genus determination in [Spectral audit, §6][S].

Every division stabilizer at either full special level consists of the four scalars. Indeed it is finite by discreteness and compactness, and a noncentral torsion element would generate $E(\zeta_m)$ of relative degree five. This would require $\varphi(m)=5$ or $\varphi(m)=10$ with $i\in\mathbf Q(\zeta_m)$. The latter possibilities $11,22$ have quadratic subfield $\mathbf Q(\sqrt{-11})$. Thus the mass gives 403 classes, also for the other type if the two incidence degrees agree. No such uniform stabilizer argument applies to the matrix classes.

## 4. From the virtual test to ordinary traces

Each averaged normalized projector has the same trace against any operator away from 5 as the original projector, by cyclicity on the common finite level. Adjacent reordering of two successive blocks leaves the fixed count unchanged. Hold the outer flag fixed and take annihilators in the intermediate quotient to exchange complementary dimensions for the transpose, which is similar to the original action. This proves (1) by grouping compositions. It also explains why one cannot replace the flag sum by an unweighted alternating sum. At an elliptic element with irreducible reduction only the one-block flag survives on the standard lattice, and its required coefficient is five.

Projection gives functions on the entire finite double quotient, with inner product weighted by reciprocal stabilizers at fixed Haar normalization. The trace is the ordinary sum of diagonal entries in the point basis. A further inverse-stabilizer factor in that sum would double count. Right convolution counts translated cosets with repetitions even when several land on one global class. These statements follow by decomposing the compact quotient into its level orbits, each a compact group divided by its finite stabilizer. They are independent of the choice of enumeration algorithm.

Equation (1) is a trace identity on a common algebra. It does not assert an algebra homomorphism sending division units to $f$. Insert $P(R,H)$ **once** at 2, keeping the 5-test unchanged. For any self-adjoint $R$ choose a real polynomial one at zero and zero at all nonzero eigenvalues of all eight finite operators. This gives nullity transfer and, after multiplication by a commuting $H$, kernel trace transfer. More generally each joint multiplicity for a commuting self-adjoint family is the signed sum of the matrix multiplicities by interpolation. A negative value in any joint eigenspace would falsify the data. Equivalently
$$
 \det(1-tR_G)=\prod_\alpha\det(1-tR_\alpha)^{w_\alpha}
$$
for the seven grouped weights, by the power traces. Cancellation of the entire denominator is compulsory.

Using just the entries of [Compute, lines 37–48][C], these independent arithmetic checks reproduce the transferred quantities.

~~~python
w = (5,-5,-5,5,5,-5,1)
def dot(v):
    return sum(a*b for a,b in zip(w,v))
assert dot((1,781,20306,121836,629486,3776916,22661496)) == 7428096
assert dot((2,10,25,70,149,532,2133)) == 403
assert dot((225,567,857,2015,3377,10507,37715)) == 6145
assert dot((50625,87885,104353,200429,266277,670829,2017685)) == 289005
assert dot((1,5,10,27,44,121,321)) == 1
assert dot((5,1,-22,-69,-140,-419,-1191)) == -11
~~~

With the local incidence identity $R=D^*D=15I+3H+T_{11}$ and the seven certificates, this proves rank 402 and the eigenvalues $H=-11,T_{11}=18$ on the unique kernel line. The building identity is a separate geometric input, see [Ratio Test, §§1–3][R], [Yang, §2.4, Proposition 2.19](https://arxiv.org/pdf/2406.16774#page=12) for the similitude model, and [Parkinson, Proposition 1.5 and (1.7)–(1.8)](https://arxiv.org/pdf/math/0604058#page=8) for the sphere formulas. Applying the similitude model to full isometry stabilizers needs the type and translation check in Ratio Test. None of this is needed for (1).

## 5. What the kernel tells us before classifying packets

Here the numerical and incidence hypotheses of the preceding paragraph remain in force.

* Decompose the genuine compact automorphic spectrum into irreducible copies. The operator on fixed vectors preserves each copy. Since the total kernel is a line, it lies in one irreducible copy, whose representation occurs with multiplicity one, as every equivalent copy would supply another kernel vector. Equivalently the cyclic representation generated by the line is irreducible. Complex conjugation preserves the line by reality of the incidence matrix and commutes with the right action, so this representation is self-contragredient. The constant is excluded by its $R$ eigenvalue 225.
* Division-unit invariants force the entire local component at 5 to be a character of the reduced valuation quotient, since the unit group is normal. The central character is trivial. Indeed the center has full compact invariance and trivial infinity, and the norm-one torus has one class here. A norm-one idele has opposite valuations above split primes and zero elsewhere. Its fractional ideal is a quotient of an ideal and its conjugate, and Gaussian principality supplies a norm-one rational generator. Thus the local valuation character has fifth power one by scalar valuations and square one by self-duality, hence is trivial. This also works for the opposite kernel when both spaces have dimension 403.
* With the special-vertex sphere description of [Ratio Test][R], both local fixed spaces in an irreducible representation have dimension at most one separately. Indeed the same-type double cosets are inversion invariant by the signed Weyl group, so their Hecke algebra is commutative. The analogous fixed-line property elsewhere follows from spherical theory and the valuation quotient. Consequently 403 counts **copies** at each level. The only one-dimensional representation there is the constant. For an automorphic character triviality on the derived adeles follows by strong approximation off a matrix split prime, where $\mathrm{SL}_5$ is perfect. Every rational norm-one element is a reduced determinant on $G(\mathbf Q)$. Choose $h$ of the prescribed reduced norm by Hasse–Schilling–Maass. The positive symmetric $h^{-*}h^{-1}$ has reduced norm one. The norm-one lemma of §2 gives $k^*k=h^{-*}h^{-1}$ with reduced norm of $k$ one, and $kh$ is the desired isometry. Local determinant images of the levels give the full compact units by an integral unit line at standard places, the Witt middle line for the other special vertex, and unramified unit norms at 5. The same torus argument finishes.
* In fact the union has 404 copies counting repetitions of equivalent automorphic representations in the spectrum, using the mixed-double-coset generation of [Ratio Test, §3][R]. One can see generation without Satake normalization. For dominant integral $\lambda=(a,b)$ multiply a same-type sphere by the incidence step $\omega=(1/2,1/2)$. In an apartment the displacement $\lambda+\omega$ occurs with positive coefficient. All others are strictly lower by the vector triangle inequality and type, hence have strictly smaller Euclidean norm by dominance. Every dominant mixed distance is of this form. Induction on norm gives every mixed operator, using incidence first and a sphere on the target. If incidence kills an irreducible fixed line then projection of every translate onto the other fixed space vanishes, forcing that space to be zero. Thus 402 copies are common, including the constant, and one copy on each side is exclusive. The two exclusive representations are genuinely distinct. This calculation leaves open repetitions among the common copies. Strong approximation used above is the simply connected noncompact-place theorem, e.g. Platonov–Rapinchuk, *Algebraic Groups and Number Theory*, Theorem 7.12.

### Extra implications for the arithmetic reading

The following distinctions prevent a trace identity from doing the work of a packet theorem.

1. The unit trace by itself forgets the value of an unramified division character on a uniformizer. For instance distinct fifth-root valuation characters agree both on units and on scalars. The argument for the exceptional line uses its real structure. To vary the valuation in a spectral separation argument one needs additional test identities. For this limited purpose even the entire unit-invariant local algebra is accessible. It has basis the indicators of valuation $j\in\mathbf Z$. Multiples of five are scalar translates of the unit test. All other slices are compact and entirely regular elliptic by prime degree, so use regular local transfer [Badulescu, §4.6](https://arxiv.org/pdf/0704.2920#page=26) and cut the matrix test to a compact open set of irreducible polynomial coefficients containing the compact polynomial image. This preserves matching and excludes scalars and singular terms. Section 2 then applies unchanged. Thus no conjectural trace extension on the division side is necessary for these slices.
2. To use such identities for classification one must still evaluate local **representation** traces and separate the finite Hecke corners. The additional argument in [Spectral audit, §4][S] uses unitary classification, ordinary local Jacquet–Langlands with sign $(-1)^4=1$, and strong approximation for the determinant row. On this level the two possible surviving matrix shapes at 5 are an unramified Steinberg twist or a determinant character. A product from a proper Levi has zero regular elliptic character. In degree five a lone unitary Speh is discrete or the character row, and discrete transfer with unit invariants is forced by the division valuation quotient. Matching on the regular set in this character integral suffices because singular loci have Haar measure zero there. The analogous shortcut in the rational geometric sum would have been invalid.
3. To conclude *distinct supports*, one needs simple generic matrix base change with multiplicity one and the local identification of the spherical choices. These are additional inputs in [Spectral audit, §5][S] and [403 Supports, §§1–3][A], including [Chen–Zou, Theorems 2.1, 2.6 and §§3–4](https://ems.press/content/serial-article-files/51452?nt=1) with their quasi-split dependencies. To label supports by arithmetic representations one further uses the forward compatible system and local compatibility in [Arithmetic audit][W]. Neither arithmetic inversion nor an unproved December manuscript enters (1). This report does not independently verify the packet foundations.
4. More precisely, assume that at each level copies inject into supports, that the support lists agree, and that a common tensor has the same support at both levels. The common 402 copies then leave exactly one shared support with two different tensors, and the union counts 403 distinct noncharacter tensors. These abstract conditions suffice for the two-level assertion. A claim exhausting unrestricted-level fibres additionally needs the local packet sizes and global occurrence. With the normalized dyadic Satake and WD identification of [Ratio Test][R], the exceptional line has $x+y=(-11-3)/4=-7/2$ and $(2+x)(2+y)=0$, so the two reciprocal sums are $-2,-3/2$. This yields $(t-1)(t+1)^2(t^2+3t/2+1)$. Without that identification the established labels are Hecke eigenvalues. The rank alone cannot identify the supports of the two exclusive lines with one another.

**Bottom line.** The global geometric comparison supplies exactly the trace functional required by Compute, at all powers and all compact classes. No extra spectral assumption belongs in that step. For the numerical rank the remaining independent checks are the finite certificates and the dyadic incidence interpretation. For the arithmetic claim the extra work begins with identifying actual representation transfers and their supports.

[C]: https://github.com/jawest/langlands-atg/blob/5b08c724584650661d465e40107bc6bc985148ee/research/reductive-reciprocity/FIELD-CUT-U5-403-COMPUTE.md#L14-L48
[S]: https://github.com/jawest/langlands-atg/blob/5b08c724584650661d465e40107bc6bc985148ee/research/reductive-reciprocity/FIELD-CUT-U5-SPECTRAL-REFEREE.md
[R]: https://github.com/jawest/langlands-atg/blob/5b08c724584650661d465e40107bc6bc985148ee/research/reductive-reciprocity/FIELD-CUT-U5-RATIO-TEST.md
[A]: https://github.com/jawest/langlands-atg/blob/5b08c724584650661d465e40107bc6bc985148ee/research/reductive-reciprocity/FIELD-CUT-U5-403-SUPPORTS.md
[W]: https://github.com/jawest/langlands-atg/blob/5b08c724584650661d465e40107bc6bc985148ee/research/reductive-reciprocity/FIELD-CUT-U5-ARITHMETIC-REFEREE.md
[Co]: https://www.cambridge.org/core/services/aop-cambridge-core/content/view/701F58A4E45B1986A4CF2EC8DF09097F/S0008414X00055346a.pdf/transfer-of-representations-and-orbital-integrals-for-inner-forms-of-gln.pdf#page=24
[PR]: https://arxiv.org/pdf/0806.0596#page=16
[PRj]: https://ems.press/journals/cmh/articles/4122
[M1]: https://www.jmilne.org/math/CourseNotes/CFT.pdf#page=118
[M2]: https://www.jmilne.org/math/CourseNotes/CFT.pdf#page=139
