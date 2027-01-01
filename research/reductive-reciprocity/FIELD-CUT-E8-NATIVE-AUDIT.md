# The signed symmetric images in compact $E_8$ — a rigidity and mass audit

[Draft under review, §§1–5](https://github.com/jawest/langlands-atg/blob/5c4f209036cb0e1f29063d61c0153cd0ae7196b3/research/reductive-reciprocity/FIELD-CUT-E8-NATIVE-ODD.md). References X below link to the pinned source of *The arithmetic tensor curve*, XXII, at a2bbc6fd. Every use of X is conditional on its statements and upstream hypotheses. The first four sections and the root calculations in §5 are independent of that manuscript.

**Decision.** All five rows survive. Each has one strict bounded Weil class already at the cofinite exterior, and conditional pinned discrete multiplicity one on split $E_8$. The full quadratic eigenspace gives exactly $A_{k-1}^{\,b}$ as derived centralizer type, including after passage to the exceptional factor of a nonidentity insertion and throughout its universal comparison fibre. This replaces the numerical rank cutoff. A single $D_8$ insertion suffices for conditional occurrence. Two refinements matter in interpreting the construction. Extension by divisibility alone controls only the inertia order of the marker. Even with a quadratic marker one must compute saturation before counting components.

|$k$|$D$|$b$|$a$|$\dim S$|components with quadratic marker|$D_8$ insertions|$E_7 A_1$ insertions|
|---:|---:|---:|---:|---:|---:|---:|---:|
|3|229|1|6|3|12|27|36|
|3|229|2|4|3|12|9|6|
|4|1957|1|5|4|48|11|20|
|5|38569|1|4|5|240|5|10|
|6|517732482089|1|3|6|720|3|4|

Add one identity insertion per row. The symmetry order is $2^a$, where $a=8-b(k-1)$. Components count the image closure, symmetries its centralizer.

## 1. Fields and characters

Put $g=\prod_{j=0}^4(x+j)$. Take in order $x^3-4x+1$, $x^4-4x^2-x+1$, $g+1$, $(x-3)g+1$. The tests below check all roots real, irreducibility modulo $3,2,2,3$, and the displayed squarefree discriminants prime to six. Thus the polynomial orders are maximal. A ramified prime contributes exactly one to the discriminant valuation, forcing one tame quadratic factor of residue degree one and otherwise unramified factors by the different inequality. Inertia acts as a transposition in the splitting field $R$. Inertia normally generates by Minkowski, so the transposition graph is connected by transitivity and the group is $S_k$.

For $F=\mathbf Q(\sqrt{-3D})$ we have $M=RF=R(\sqrt{-3})$, CM with absolute group $S_k\times C_2$ since $R$ is totally real and its sign field is $\mathbf Q(\sqrt D)$. The subgroup over $F$ is the graph of sign. Absolute inertia at $D$ and at 3 has order two and maps faithfully to the quotient defining $F$. Elsewhere it is trivial. Thus $M/F$ is everywhere finite-unramified, with quadratic sign subfield $J=\mathbf Q(\sqrt D,\sqrt{-3})$. Every abelian subfield of $M$ lies in $J$. In particular $\mu(M)=\mu_6$ since the quadratic subfields exclude $i$ and the abelianization excludes cyclic quartic or higher cyclotomic groups.

The draft's odd-order exclusion also passes under its regular integral angular and finite-unramified hypotheses. For a finite Weyl field take its absolute normal closure $N$ and restrict the torus characters to $W_N$. On a finite-index subgroup of units each angular monomial is one. Apply all automorphisms to these algebraic equalities, then take absolute logarithms. Dirichlet's theorem says the sums of paired exponents are constant for each translated pairing, hence zero by total sum zero. All complex conjugations negate the exponent functions. Their pairwise products fix the regular angular vector by transport, thus act trivially on the Weyl field. Normality of the subgroup they generate makes them trivial on $N$. Hence conjugation is central and $N=N^+F$. For odd relative degree the relative normal closure still has odd degree by the subdirect product embedding. Absolute inertia has order at most two by unramified compositum over $F$, so acts trivially on the odd-degree Galois field $N^+$. Minkowski finishes.

For any positive $l\in6\mathbf Z$, take the Hecke character $\theta$ with angular part $(z/\bar z)^l$ at one complex place of $M$, trivial elsewhere at infinity and unramified at finite places. Indeed $u/\bar u\in\mu_6$ for any unit by Kronecker, so the inverse angular value on principal ideals is well-defined and extends by circle divisibility. No ideal class assumption is needed. The convention is a unitary angular parameter with exponent pair $(lv,-lv)$ up to orientation. No assertion about a motivic normalization is needed.

### Quadratic markers, including the specified 37

A uniform alternative uses $\delta=A+4\sqrt D+4\sqrt{-3}$ with $A=21,81,21,1$ in increasing degree. Its absolute norm
$$
 P=(A^2+16D+48)^2-64A^2D
$$
is respectively $10784113,616250113,380332542193,68620012291348066338868033$. The code proves primality by checking the prime powers in $P-1$ and witnesses forcing the order modulo each prime divisor of $P$ to be divisible collectively by $P-1$. Thus $(\delta)$ is one degree-one prime over a completely split unramified prime in $J/\mathbf Q$. The polynomial $X^2-X+(1-\delta)/4$ has unit discriminant away from this prime, even above two. Odd valuation gives ramification there. The character of $J(\sqrt\delta)/J$ has exactly the required conductor.

For $D=229$ the original prime $\mathfrak P$ with residues $(9,16)$ at 37 works even with global order two. Here are details of the extra extension check. Write $K=\mathbf Q(\sqrt{229})$. Every unit of $J$ is a root of unity times a real unit. Otherwise after multiplying by a sixth root it would be anti-real, hence in $\sqrt{-3}K$, with odd valuations at both primes over 3. The least unit above one is $\epsilon=(15+\sqrt{229})/2$ by $x^2-229y^2=\pm4$ and $y\ge1$, and has norm $-1$. Its residue 12 and all sixth roots are squares. Thus the residue symbol defines a character on the kernel of the ray class projection to $\mathrm{Cl}(J)$.

The class number of $K$ is odd. A class of order two would be invariant under conjugation. For a representing ideal $\mathfrak a$ with $\mathfrak a'=(t)\mathfrak a$, adjust $t$ to norm one by $\epsilon$, then use Hilbert 90 to obtain an invariant ideal in the same class. Such ideals are generated by rational ideals and the principal ramified prime. For discriminant $-687$ the reduced positive primitive forms have $(a,b)=(1,1),(2,\pm1),(3,3),(4,\pm1),(6,\pm3),(8,\pm7),(12,\pm9)$, by $|b|\le a\le\sqrt{687/3}$ and $c=(b^2+687)/(4a)\ge a$ with positive boundary sign. Thus $h_F=12$. By the analytic class number formula at zero applied to $\zeta_J\zeta_{\mathbf Q}^2=\zeta_K\zeta_F\zeta_{\mathbf Q(\sqrt{-3})}$, with regulator $R_J=2R_K$ and root orders $6,2,2,6$ for $J,K,F,\mathbf Q(\sqrt{-3})$, one gets $h_J=6h_K$.

Now $\alpha=(11+\sqrt{229})/2$ has norm $-27$ and trace prime to 3, so $(\alpha)=\mathfrak q^6$ in $J$ for one prime above 3. The class of $\mathfrak q^3$ is nontrivial. A generator divided by its CM conjugate would be a unit of absolute value one everywhere at infinity, hence a sixth root. Multiplication of the generator by a sixth root would make it real or anti-real, impossible with valuations $(3,0)$. This generates $\mathrm{Cl}(J)[2]$. To extend the residue symbol quadratically it suffices and is necessary to kill the ray kernel intersected with doubles of the ray group, by linear extension modulo doubles. Any such double comes from a lift of the trivial class or this generator, modulo doubles of the kernel. The only test is therefore $\alpha$, whose residue 10 is a square. This proves the stronger assertion. In general a character of the order-two subgroup in $C_4$ illustrates the danger of assuming quadratic extension by divisibility.

## 2. The image, integrally

Write $\Lambda=D_8\cup(\mathbf1/2+D_8)$, $D_8$ the even-sum integer lattice, $T=\mathbf R^8/\Lambda$ in compact $E_8$. On the first $bk$ entries permute $b$ successive blocks simultaneously, and multiply the entire matrix by sign to obtain $\rho$. To lift the permutation alone use the simply connected cover $\mathrm{SU}(7)$ for the differences on the first seven axes. Its real permutation matrices corrected on axis seven by their determinants form a group since $bk\le6$. The compact Chevalley involution inverting $T$ can be chosen to act by complex conjugation there. Indeed its phases on the six chain root vectors can be corrected independently by $T$ since independent characters give a surjective map of compact tori. This adjustment still squares to one by inversion. The automorphism is inner and its representative squares to one by centerlessness. It commutes with the corrected real matrices, so multiplying by it on odd permutations gives the desired section $\sigma$. This argument requires no global splitting of the Weyl extension.

Put $v=(2,4,8,16,32,64,128,256)$ and $m=e_7-e_8$. For cosets $s_i$ of $W_M$ in $W_F$ write $ws_i=s_{wi}h_i(w)$. In additive circle notation take
$$
 f(w)=\sum_i\rho(wi)v\,\theta(h_i(w)).
$$
Add the identical construction for $J$, $m$ and the quadratic marker, calling the sum $f'$. The second construction descends to the two cosets since $A_k$ fixes $m$. The identity $h_i(wu)=h_{ui}(w)h_i(u)$ gives the crossed law for both, hence $q(w)=f'(w)\sigma(\bar w)$ is a homomorphism. Conjugate local inclusions are understood via global Weil reciprocity. Only one coset sees the angular place above the chosen embedding of $F$. Finite inertia lies in $W_M$ and contributes nothing for $\theta$. At the marked prime of $F$ exactly one of the two $J$ cosets contributes $m/2\ne0$ by primitivity. At its rational conjugate both vanish. This precludes descent, including for the exterior by §4. Changing $l$ changes angular length.

The unmarked values $f(w)$ all lie in the image $S$ of the product of circles with vectors $\rho(i)v$. Conversely the infinite local circle and its conjugates generate this entire torus already in $q(W_M)$. The finite marker contributes only $0,m/2$ and inertia supplies the latter separately. Thus $q(W_M)=S+\langle m/2\rangle$ and the image is closed. The orbit lattice $L$ is generated by $v$ and
$$
 2\sum_{j=0}^{b-1}8^j(e_{i+jk}-e_{i+1+jk}),\quad 1\le i<k.
$$
Indeed swap the first two entries in each block and transport the difference, ignoring overall signs in the lattice. Conversely every difference of permuted vectors is a combination of these. Its Smith factors are one followed by $k-1$ twos. Circle powers are surjective, so the actual cocharacter lattice is $L^{\rm sat}$ of rank $k$. The content of $m$ modulo $L^{\rm sat}$ is the ratio of maximal determinantal divisors of $[L,m]$ and $L$ by a basis adapted to saturation. The code gives one except at $k=6$, where it gives six. Thus $m/2$ belongs to $S$ exactly there. This explains the component column without erasing inertia.

Distinct entries and dominance of the last over the rest exclude all root zeros for $v$. Hence $Z(S)=T$ by regularity. The full centralizer is $T^{S_k}$. The vectors $e_i+e_7$ for $1\le i\le bk$ split off a signed permutation summand via integral pairings with $e_i+e_8$ having identity cross matrix. The kernel has equal first $bk$ coordinates, hence pure sign. Each block contributes one fixed bit by the odd point stabilizer, each leftover circle one bit by inversion. This proves ellipticity and the symmetry order. In particular the two cubic actions are distinguished by their different centralizers.

## 3. The three-cycle test

Take a pointwise conjugate compact map on the same domain. In the joint compact closure both projections are injective by closedness of conjugacy and the identity test. Conjugate to agree on a dense generator of $S$, hence on $S$. Corresponding elements differ by $T$ because they act identically on $S$. For mates $t,t'$ over trivial Weyl action, $tu,t'u$ are Weyl conjugate for every $u\in S$. A single Weyl element works on a relatively open subset by the finite closed cover. Taking ratios forces it to fix $S$ pointwise, hence to be trivial. This proves exact equality on the kernel, including its possible extra component. The difference now factors as a crossed homomorphism $c:S_k\to T$.

For a three-cycle $r$ average $v$ over its powers. The corresponding circle $C\subset S$ has exactly the moving triple differences as vanishing roots in each block. Three distinct powers cannot sum to three times a power of two by binary expansion, and in the two-block case the averages are $14/3,112/3$. Dominance still excludes half-roots. A lift $h$ in the closure commutes with $C$ and its mate $c(r)h$ has the same cube since $h^3$ lies in the kernel. Choose $z\in C$ avoiding all equations $\nu(h^3z^3)=1$ for characters of $T$ nontrivial on $C$. Each excludes finitely many points. By character separation the closure of the powers of the common cube contains $C$. A conjugator of the products by $z$ lies in the connected torus centralizer $L_C=Z(C)$ (connectedness for centralizers of tori). Passing to its abelianization gives
$$
 c(r)\in T\cap[L_C,L_C]=(1-r)T .
$$
Indeed the intersection is the maximal torus of the derived subgroup, by self-centralization of that maximal torus there, and both sides have the same triple sum-zero planes.

On pure sign circles this kills all three-cycles, hence $A_k$, and doubling kills the residual cohomology of inversion. On each signed permutation block the stabilizer coordinate similarly kills $A_{k-1}$, including its trivial case. Kill its remaining stabilizer cocycle by doubling. For $g_i k=i$ put $t_i=c(g_i)_i$ in this block. Comparing $gg_i$ with $g_{gi}$ times a stabilizer gives $c(g)_{gi}=t_{gi}-\mathrm{sgn}(g)t_i$. Thus the entire difference is a coboundary. Omitting the cube step would leave genuine spurious classes already on a sign circle for $S_3$, with values $1/3$ on a generating three-cycle and zero on a generating reflection.

## 4. Two different recovery statements

**Ordinary Weil groups.** Here is a proof from cofinite classes alone for bounded maps, independent of X. Use the relative Weil group limit and abelianization [Tate, *Number theoretic background*, §§1–2](https://www.math.ias.edu/~goresky/pdf/3-01Tate.pdf#page=2). Both compact maps factor through a common relative Weil group for some finite Galois $L/F$ by the no-small-subgroups property applied to the kernels in the inverse limit. Thus they are abelian on $W_L$. Even if boundedness was not imposed but actual good Frobenius images are conjugate to the given compact elements, the same factorization in the complex Lie group gives boundedness. The norm-one idele classes are compact and a power of one good Frobenius in $W_L$ generates a cocompact subgroup on the log norm line. Its image has relatively compact powers. This argument requires actual conjugacy or semisimple images.

For any $g\in\mathrm{Gal}(L/F)$ pass to $L^{\langle g\rangle}$. Good agreement persists by Frobenius powering. In any algebraic test representation restrict to the coset of $g$. Only $g$-fixed $W_L$ weights contribute trace. On each fixed weight space diagonalize a lift of $g$, obtaining a sum of unitary Hecke characters of the intermediate field since this lift and $W_L$ generate its Weil group. Multiply the difference of these sums by the indicator of that coset, a linear combination of cyclic quotient characters. The result is a virtual complex combination of Hecke characters vanishing at almost all primes. Multiply by each inverse character and sum with weights $N\mathfrak p^{-s}$ as $s\downarrow1$. Hecke nonvanishing on the one-line and bounded higher powers leave just its coefficient times $\log(1/(s-1))$ up to bounded terms. Thus all coefficients vanish. Varying $g$ gives pointwise character equality, hence conjugacy by compact character separation. Apply §3. The same reasoning detects the asymmetric inertia against field conjugation.

**Marked arithmetic source.** Use [X 528–607](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L528-L607) and [X 838–851](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L838-L851) with the prescribed simultaneous admissible markings, quotient $b:Z_F\to W_F$, local Weil lifts, geometric Frobenius, trivial Deligne and Arthur factors. Take the split position with finite coordinate $q b$. It is bounded and good almost everywhere, with trivial split central prescription. [X 619–661](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L619-L661) and [X 707–744](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L707-L744) supply linear and pointwise recovery for bounded Arthur competitors on this fixed source before evaluation, using the manuscript's own global comparison. At ordinary identity this kills the competing Arthur torus, hence its entire algebraic group. At Arthur identity it kills $\ker(q b)$ in the finite coordinate. Compact realizations are legitimate by boundedness and complex conjugacy of compact elements reduces to compact conjugacy by polar decomposition. Thus §3 applies, with the same image by surjectivity. This proves conditional uniqueness both at the exterior and at the entire tuple $y$. [X 790–851](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L790-L851) leaves no central localization quotient for centerless simply connected dual $E_8$, and $S^+(q b)$ is the literal centralizer. Applying the ordinary Weil argument directly to an arbitrary marked competitor would have assumed a factorization still to be proved.

## 5. The actual Levi for every relevant action

Write $\chi$ for the quadratic sign character of $J/F$. Its full eigenspace $X$ on the complex adjoint is the complexified Cartan subspace constant on each block and free elsewhere. Indeed it is fixed by $S$ (the kernel of sign contains the angular circles), so lies in the Cartan. Its dimension is $a$. No half-root kills it because coordinate eight is free. Precisely the differences within individual blocks kill it. Thus its centralizer has derived type $A_{k-1}^{\,b}$.

Each insertion $s\in T^{S_k}$ is represented by $\lambda/2$ with $\lambda\in\Lambda$ constant on each block. This follows from the integral splitting in §2, lifting fixed bits to constant bits on each block and to arbitrary bits on the pure sign summand. In particular every difference just found is a root of the fixed algebra. For enumeration reduce the integral part of $\lambda$ modulo two, retain the possible half shift, and use the all-ones vector in $2\Lambda$ to force first bit zero. Even sum is required. The residual parity of the sum of removed pairs is encoded by adding $2y e_8$, $y=0,1$, since $2D_8$ consists of even vectors of sum divisible by four. This gives distinct complete representatives.

The root test $(\beta,\lambda)\in2\mathbf Z$ gives the table, with 112 or 128 roots for each nonidentity case. By simply laced classification in rank at most eight these force $D_8$ or $E_7+A_1$ respectively (compare [X 146228–146238](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L146228-L146238)). In the latter case the $A_1$ root line $\mathbf C\alpha$ is stable under the image by uniqueness of that factor, and transforms by sign since there are no Cartan invariants. Hence $\alpha\in X$. In the $E_7$ Cartan $\alpha^\perp$ the full sign space is
$$
 X_7=X\cap\alpha^\perp,\qquad \dim X_7=a-1.
$$
Indeed no root space can occur, also apparent by projecting the regular connected torus into adjoint $E_7$ where every $E_7$ root retains its restriction. A root of $E_7$ killing $X_7$ kills $X=X_7\oplus\mathbf C\alpha$. Conversely all the block differences survive the insertion and are perpendicular to $\alpha$, so belong to $E_7$. This proves exactly the same type for the exceptional insertion factor. For $D_8$ the full Cartan is retained and the same calculation works directly.

**Uniformity over competing lifts.** A calculation on just one realization need not justify a mass comparison. For each of the $E_8,E_7$ actions here project a bounded lift in the universal model of [X 118903–118947](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118903-L118947), and any competitor with its whole tuple, to the simple adjoint group. Both diagrams are trivial. By [X 707–744](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L707-L744) the projections are pointwise conjugate. The joint compact graph argument of §3 aligns them on the projected connected torus. Its centralizer in that adjoint group is exactly the Cartan torus by regularity. Thus corresponding elements differ by Cartan elements, inducing identical actions on the **entire** Cartan. For both maps the full sign space lies there by agreement on the angular circles and their conjugates. The spaces therefore agree after alignment. Central twists disappear in the projection. This proves uniformity without a strict uniqueness claim for any enhanced $E_7$ fibre. It also explains why a numerical multiplicity alone would have been a weaker tool.

## 6. Conditional ledger for the pinned tensor

Use only the following manuscript implications in addition to marked recovery in §4.

1. **Strict mass.** [X 118862–118901](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118862-L118901) defines the normalization $B_D$ and $R_D(y)=\sum_{[q]}1/s_D(q)$ using simultaneous global conjugacy and separate whole local maps, prior to any central localization quotient. [X 118903–118974](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118903-L118974) defines $h(c)=B_U(y_U)/R_U(y_U)$ on the single universal enhanced group $U$ with the indicated diagram. It supplies the bounded lift, positive denominator, invariance under changing it by central twist, product over simple-ideal orbits at stabilizer fields, and weighted strict mass. No positivity of the numerator is presumed.
2. **Insertions.** [X 120444–120478](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L120444-L120478) gives the actual record with its Weil cosets, ellipticity and equality of fixed connected centers for the trivial Arthur homomorphism and each symmetry. [X 120574–120605](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L120574-L120605) gives $w(p,s)=h_H(r)$ for the connected fixed kernel and reduction to the exceptional product. Here the stable simple ideals cannot be permuted across unequal types. [X 122603–122616](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L122603-L122616) supplies the classical units. Even [X 122628–122630](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L122628-L122630) suffices for the simple weights needed here, since the types $D_8,A_1,A_{k-1}$ have diagram group of order at most two, using the product convention for repeated factors.
3. **Scope of descent.** For either exceptional action the diagram is trivial and opposition acts trivially on the diagram, so the joint image with $\chi$ is precisely the order-two group generated by the pair of opposition and $-1$. [X 145445–145471](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L145445-L145471) specifies auxiliary fields. The guarded step [X 146162–146175](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L146162-L146175) and gateway [X 146286–146314](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L146286-L146314) impose extra prescriptions which the given everywhere-unramified sign extension cannot simply be assumed to meet. [X 146717–146734](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L146717-L146734) treats this first joint image and [X 147076–147112](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147076-L147112) states the jet result with restriction and inflation back to the original field. It is [X 147669–147691](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147669-L147691) that supplies stable descent on **any** whole bounded ordinary tuple at an elliptic arithmetic exterior for these diagrams and characters, including zero mass. The adjacent corollary [X 147693–147715](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147693-L147715) alone would not handle either exceptional type here.
4. **Comparison of sums.** In the universal model use the full eigenspace dimension $d=a$ or $a-1>0$. [X 119303–119347](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119303-L119347) gives constancy and torality. Combine the preceding stable descent with [X 119349–119428](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119349-L119428) to get
$$
 B_U(y_U)
 =\sum_{[X']_W,\ \dim X'=d}\frac{1}{|\Omega_{X'}|}
       \sum_{f\mapsto y_U} B_{U_{X'}}(f)
 =\sum_{[q']\in\mathcal P_U(y_U)}
       \frac{h_{U_{X_{q'}}}(q')}{s_U(q')}
 =R_U(y_U).
$$
The orbit stabilizer cancels the normalizer divisor leaving the original symmetry denominator. The last equality uses §5 for **every** term and the classical units. Thus the ratio defining each required exceptional weight equals one. This does not compare individual summands of two general mass expansions. The original draft's rank alternative also works since $8-a\le5$ and the subsystems are simply laced.
5. **Count.** By [X 121750–121810](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121750-L121810) for the quasi-split pinned generic tensor with the fixed additive character, §4 gives exactly one index $p$ and
$$
 m_{\rm disc}(\pi_*(y))=2^{-a}\sum_{s\in T^{S_k}}w(p,s)=1.
$$
The ambient strict reciprocal and normalized primitive masses are both $2^{-a}$. This says nothing about a global Whittaker period. Individual other members require the separate enhancement formula [X 121621–121687](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121621-L121687).

**Minimum needed.** There is no further row-specific premise if these X statements are granted. In fact [X 121758–121766](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121758-L121766) and a single classical insertion with empty exceptional list imply occurrence without quadratic descent or uniqueness. For exactness, after uniqueness and the classical units, let $d_8$ count the $D_8$ insertions and $H$ be the sum of the remaining weights including identity. Exactness is equivalent to $H=2^a-d_8$. Even the upper bound $H<2^{a+1}-d_8$ suffices by integrality and occurrence. Nonnegativity alone cannot do this, since adding $2^a$ to the identity weight preserves integrality of the pinned average. The essential extra spectral input used here is the whole-tuple stable comparison in step 3 for the specified universal lifts. Neither the combinatorial character-flat count nor the unramified arithmetic construction supplies it. No independent verification of that spectral theorem is claimed.

## 7. Reproduction

Run with Python 3 and SymPy. The columns of $B$ form a lattice basis by membership and covolume one. Roots and insertion representatives are doubled in the pairing test, hence the modulus eight. These finite checks supplement the proofs and do not test the spectral identities.

~~~python
import sympy as s
from sympy.matrices.normalforms import smith_normal_form
from itertools import combinations,product
x=s.Symbol('x')
g=s.prod(x+j for j in range(5))
for f,p,D,a in [(x**3-4*x+1,3,229,21),(x**4-4*x*x-x+1,2,1957,81),(g+1,2,38569,21),((x-3)*g+1,3,517732482089,1)]:
    assert s.discriminant(f,x)==D and s.gcd(D,6)==1 and D%4==1
    assert max(s.factorint(D).values())==1 and s.Poly(f,x,modulus=p).is_irreducible
    assert s.Poly(f,x).count_roots(-s.oo,s.oo)==s.degree(f)
    P=(a*a+16*D+48)**2-64*a*a*D
    fac=s.factorint(P-1)
    assert s.prod(l**e for l,e in fac.items())==P-1 and all(l<2**64 and s.isprime(l) for l in fac)
    for l in fac:
        assert any(pow(t,P-1,P)==1 and s.gcd(pow(t,(P-1)//l,P)-1,P)==1 for t in range(2,100))
    print(D,P)
B=s.eye(8)
for j in range(7): B[7,j]=-1
B[7,7]=2
B[:,0]=s.ones(8,1)/2
assert abs(B.det())==1
v=s.Matrix([2**j for j in range(1,9)])
def inv(A):
    return [abs(i) for i in smith_normal_form(B.inv()*A,domain=s.ZZ).diagonal() if i]
e=s.eye(8)
m=e[:,6]-e[:,7]
for k,b in [(3,1),(3,2),(4,1),(5,1),(6,1)]:
    A=s.Matrix.hstack(v,*[2*sum((8**j*(e[:,i+j*k]-e[:,i+1+j*k]) for j in range(b)),s.zeros(8,1)) for i in range(k-1)])
    print(k,b,inv(A),inv(A.row_join(m)))
    roots=set()
    for i,j in combinations(range(8),2):
        for a,d in product([-2,2],repeat=2):
            roots.add(tuple(a*int(l==i)+d*int(l==j) for l in range(8)))
    roots.update(t for t in product([-1,1],repeat=8) if s.prod(t)==1)
    assert len(roots)==240
    def dot(t,w): return sum(x*y for x,y in zip(t,w))
    for I in combinations(range(k),3):
        u=[3*int(z) for z in v]
        for j in range(b):
            J=[i+j*k for i in I]
            for i in J:u[i]=sum(int(v[l]) for l in J)
        assert sum(dot(t,u)==0 for t in roots)==6*b
    Xroots=[t for t in roots if not any(t[b*k:]) and all(sum(t[j*k:(j+1)*k])==0 for j in range(b))]
    assert len(Xroots)==k*(k-1)*b
    C={}
    for half,y in product(range(2),repeat=2):
        for c in product(range(2),repeat=8-b*k+b):
            w=sum(([c[j]]*k for j in range(b)),[])+list(c[b:])
            if sum(w)%2 or w[0]:continue
            w[-1]+=2*y
            u=[2*l+half for l in w]
            z=sum(dot(t,u)%8==0 for t in roots)
            assert z in [112,128,240]
            assert all(dot(t,u)%8==0 for t in Xroots)
            C[z]=C.get(z,0)+1
    print(C)
    assert sum(C.values())==2**(8-b*(k-1))
assert [u for u in range(37) if (u**3-4*u+1)%37==0]==[8,13,16]
assert all(pow(u,18,37)==1 for u in (12,10))

assert [(a,b) for a in range(1,16) for b in range(-a,a+1)
        if (b*b+687)%(4*a)==0 and (b*b+687)//(4*a)>=a
        and (b>=0 or (abs(b)<a and (b*b+687)//(4*a)>a))] == [
        (1,1),(2,-1),(2,1),(3,3),(4,-1),(4,1),(6,-3),(6,3),
        (8,-7),(8,7),(12,-9),(12,9)]
~~~
