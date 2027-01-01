# Native E₈ markers — referee report and the reversed eight-letter case

**Decision.** I accept the corrected transposition construction in [Beyond the pinned member][P] at revision 313f028e, with the packet and multiplicity claims conditional on XXII. The superseded argument identifying CM conjugation with the residue Frobenius at these primes was wrong. The two automorphisms even have different restrictions to the real quadratic subfield. The corrected unit test succeeds at all three replacement primes and fails at all three former primes. I checked it independently via integer Pell units and traces.

There is a stronger local calculation. At each new mark with one even block, the complex centralizer is
$$
 \mathbf G_m\times O_{k-2}(\mathbf C)\times (C_2)^{a-1}.
$$
The extra component acts by a reflection. For the reversed eight-letter construction of [Eight letters][8], $a=1$ and **the entire global symmetry maps trivially to each local component group**. I find two usable transposition primes, 352739 and 530177. Thus all four labels on the two-place tuple pass the conditional multiplicity test, each with multiplicity one.

| Field radicand for $F$ | $k$ | Rational primes, one place each | Candidate tensors | Discrete multiplicity one |
|---:|---:|---|---:|---:|
| $-687$ | 3 | 1553 | 64 | 1 |
| $-687$ | 3 | 1553, 7547 | 4096 | 64 |
| $-5871$ | 4 | 9689 | 32 | 2 |
| $-7688814783$ | 8 reversed | 352739 | 2 | 2 |
| $-7688814783$ | 8 reversed | 352739, 530177 | 4 | 4 |

Each row concerns its own tuple. Every other candidate in that row has multiplicity zero. Exactly one candidate per row is pinned. The arithmetic and algebraic group arguments are independent of XXII. Interpretation as actual local members and discrete multiplicities uses the conditional statements in §6. I do not certify the manuscript.

## 1. The maps being tested

Use the compact form in complex $E_8$, with torus $T=\mathbf R^8/\Lambda$, $\Lambda=D_8+\mathbf Z(1,\ldots,1)/2$, where $D_8$ is the integral even-sum lattice. We use algebraic complexifications for centralizer calculations. For $3\le k\le7$ take one block of $k$ coordinate letters, or two simultaneous triples if $k=3$. For $k=8$ take one block with $f_i=e_i$ for $i<8$ and $f_8=-e_8$. Otherwise $f_i=e_i$. In this basis $\rho$ is permutation of the blocks' letters simultaneously, times total sign. Write $b$ for the block count, $X$ for the subspace of vectors constant on each block with free remaining entries, $Z$ for its torus and $a=8-b(k-1)$.

Take the real $S_k$ splitting fields $R$ of [Native nonabelian images §1][N], [Seven letters §1][7] and [Eight letters §1][8]. In the numerical examples the respective polynomials are
$$
 t^3-4t+1,\quad t^4-4t^2-t+1,\quad
 t^8-8t^6+19t^4+t^3-14t^2-t+1 .
$$
Their discriminants are $D=229,1957,2562938261$ respectively, the last two $19\cdot103$ and $13\cdot367\cdot537191$. Irreducibility follows modulo $3,2,2$ respectively. Alternating signs occur at $(-3,0,1,2)$, $(-2,-1,0,1,3)$ and $(-36,-21,-13,-11,-3,3,11,17,21)/10$ respectively. Squarefree discriminant gives transposition inertia at its divisors. The conjugates of inertia generate by Minkowski, so transitivity gives the symmetric group. Put
$$
 F=\mathbf Q(\sqrt{-3D}),\qquad M=R(\sqrt{-3}),\qquad J=\mathbf Q(\sqrt D,\sqrt{-3}).
$$
Over $F$ the group of $M$ is the graph of sign in $S_k\times C_2$, and $J/F$ gives sign. The finite inertia groups over the rationals at 3 and the divisors of $D$ each inject into the quotient for $F$. Thus $M/F$ is finite-unramified.

For a lift $\sigma$ to the normalizer, in ranks through six use the difference-root $\mathrm{SU}(7)$ and correct the permutation determinant on letter seven. In rank seven multiply the seven-letter permutation matrix by sign. Include Chevalley inversion $c_*$ on odd elements, adjusted to act as complex conjugation on the root subgroup. The independent simple-root phases allow this adjustment. The representative inverts $T$ and squares to one by trivial center. In rank eight the differences $f_i-f_j$ are roots. For parity $e(g)\in\{0,1\}$ use
$$
             [z^{e(g)}P_g]c_*^{e(g)},\qquad z^8=-1,\quad |z|=1
$$
in the corresponding $\mathrm{SU}(8)$ model. The odd-odd phases cancel, while $z^8$ corrects the determinant. One may not reverse an ambient coordinate by a Weyl conjugacy here.

Take $v=\sum 2^j f_j$ and a finite-unramified character $\theta$ of $M$ with infinity type $(z/\bar z)^h$ at a single complex place, trivial at the others, $h$ a positive multiple of $|\mu(M)|$. The CM unit ratio is torsion by Kronecker. Thus the inverse infinity prescription on principal ideals extends by taking circle roots on the finite ideal class quotient. For $W_F/W_M$ representatives $s_i$, write $ws_i=s_{\bar w i}h_i(w)$. In additive circle notation the torus part is
$$
       \sum_i\rho(\bar w i)v\,\theta(h_i(w)),
$$
followed by $\sigma(\bar w)$. Multiplication of the coset equations gives the cocycle law. The connected image closure has Lie algebra spanned by the orbit of $v$ by the infinity circles and the finite ray class group on annihilating characters. It contains a regular direction since the final coordinate dominates. In the reversed case it fills the torus by the two nonzero projections to the constant and standard spaces. Finite torus additions preserve these conclusions.

The global centralizer is $A=T^{S_k}=Z[2]$. Indeed regularity first puts it in $T$. Differences under three-cycles have a zero entry, hence are integral if in $\Lambda$, so fixed points of the alternating group have equal coordinates modulo integers within each block. Correct integral parity on an unused coordinate. In rank eight the lattice in $f$-coordinates has integral vectors of even sum and half-integral vectors with odd sum. For odd integral offsets subtract a half from the common coordinate so the offsets become an allowed half-integral vector. Thus the alternating fixed group is $Z$, and odd permutations invert it. This proves ellipticity.

## 2. The corrected global unit condition

For the search it suffices that $M\cap\mathbf Q(\zeta_\ell)=\mathbf Q$. This holds if $\ell$ is unramified in $M$, but that stronger condition is **not** required. In the quartic row $\ell=19$ divides $1957=19\cdot103$. The intersection is abelian, hence contained in the biquadratic $J$ by abelianization of $S_4\times C_2$. None of its three quadratic fields has discriminant supported at 19, so disjointness still holds. The direct residue and Frobenius checks at 9689 also stand on their own. See [Arithmetic inverse, §2](FIELD-CUT-E8-EVEN-INVERSE.md#2-algebraic-choices-and-a-correction-to-the-prime-hypothesis).

Require rational Frobenius a transposition on $R$ and nontrivial on $\sqrt{-3}$, and $p\equiv-1\bmod\ell$ for a prime $\ell>3$ larger than every absolute root pairing with the marker $u\in\Lambda\cap X$. Choose $u$ so its only orthogonal roots are within-block differences. Then $p$ splits in $F$, and a chosen prime $v_p$ is inert in $J/F$. Its unique prolongation $\mathfrak p$ to $J$ has residue field $\mathbf F_{p^2}$.

A residue character $\lambda$ of order $\ell$ kills $\mathbf F_p^\times$, but an infinity-trivial ray character supported at $\mathfrak p$ with this restriction exists **if and only if**
$$
                  e^{(p^2-1)/\ell}=1\bmod\mathfrak p
                  \quad(e\in\mathcal O_J^\times).
$$
Indeed the residue group is cyclic and the ray class sequence quotients it by the global units. A character on the resulting subgroup extends to the finite ray class group, possibly with increased order. For a CM unit $e$, $e^2=(e/\bar e)N_{J/J^+}(e)$ with torsion first factor. This identity is global and requires no interpretation of $\bar e$ as residue Frobenius. In these biquadratic fields the roots of unity have order six by the quadratic subfields and exclusion of a cyclic quartic. Hence it suffices to test the real units.

All three $D$ equal 5 modulo 8. The index of the units of $\mathbf Z[\sqrt D]$ in the real maximal-order units divides three by reduction into $\mathbf F_4^\times$ modulo 2. Thus a generator $x+y\sqrt D$ of the integral Pell units modulo sign suffices for our primes $\ell$. Take the first continued-fraction convergent of $\sqrt D$ solving $x^2-Dy^2=N=\pm1$. This is minimal since each such solution approximates $\sqrt D$ within $1/(2y^2)$, hence is a convergent, and these denominators increase after the initial ones. For the residue $\epsilon=x+y\sqrt D$, Frobenius on the real field gives $\epsilon^p=N/\epsilon$. Thus $b=\epsilon^{p-1}+\epsilon^{1-p}=4Nx^2-2$ modulo $p$. With $L_0=2,L_1=b,L_{j+1}=bL_j-L_{j-1}$ the test is $L_{(p+1)/\ell}=2$ since $t+t^{-1}=2$ forces $t=1$. This uses only scalar modular arithmetic.

| $k$ | $p$ | $\ell$ | Chosen $\sqrt{-3D}\bmod p$ | $(x,y)\bmod p$ | $L_{(p+1)/\ell}$ |
|---:|---:|---:|---:|---|---:|
|3|1553|37|1009|157,113|2|
|3|7547|37|5825|1710,113|2|
|4|9689|19|8578|8465,2705|2|
|3|257|43|37|168,113|114|
|3|281|47|76|24,113|154|
|4|317|53|109|98,158|139|
|8|352739|5|121825|274031,102194|2|
|8|530177|11|222914|383530,522835|2|

In particular the earlier single-prime prescriptions fail as stated. The stronger existence argument in the correction also works. The desired involution on $M(\mu_\ell)$ exists by cyclotomic disjointness. Adjoin $\ell$th roots of a finite generating set of units of $J$ and their conjugates. This Galois extension has $\ell$-group kernel. Raising any lift of the involution to the odd part of its order gives an involution above it. Chebotarev gives infinitely many such primes. The radicals then reduce in $\mathbf F_{p^2}$, which suffices for the test.

Induce the ray character by the same coset formula over $J/F$ with direction $u$. On inertia the conjugate values subtract, giving coefficient $1-p\equiv2\bmod\ell$ up to choice of reciprocity. The inertia image generates $\langle u/\ell\rangle$. The conjugate prime of $F$ is untouched. This excludes descent by inertia asymmetry. Even cofinite descent as a Weil exterior would give equal adjoint sums of Hecke characters on $W_M$ by residue-degree powering and Hecke character uniqueness, contrary to the same inertia test. The construction permits independent additional such primes.

## 3. Full local centralizers at transposition primes

Write $g$ for the image of a Frobenius lift and $H=Z_{E_8}(u/\ell)$. By the simply connected semisimple centralizer theorem (Steinberg, [*Endomorphisms of linear algebraic groups*, §8](https://doi.org/10.1090/memo/0080)), $H$ is connected. The size bound on $\ell$ gives exactly the roots perpendicular to $u$, so $H=Z_{E_8}(X)$ is a Levi. For the single triple and quadruple take $(1,1,1,2,3,4,5,19)$ and $(1,1,1,1,2,3,4,13)$ respectively, with root maxima 24 and 17 and zero counts 6 and 12. For reversed eight take $s=\sum f_i$ and $u=s$. Integral roots give pairings $0,\pm2$, half-roots in these coordinates have odd minus parity and give $\pm1,\pm3$. Thus even $\ell=5$ works. Exactly the 56 differences vanish.

In each case
$$
 L=H_{\rm der}=\mathrm{SL}_k^b,\qquad
 C=Z\cap L=\mu_k^b,\qquad H/L=Q=Z/C .
$$
The full block sum-zero lattice is precisely the integral difference lattice since unused coordinates forbid half-integral entries. For reversed eight, half-integral sums are odd, giving the same conclusion without a spare coordinate. Thus the coroot lattice is saturated, and by self-duality the root lattice is primitive too. This proves both the simply connected claim and connectedness of the Levi center $Z$. For reversed eight $s$ is primitive and the quotient on this circle is of degree eight.

The ordinary local centralizer is $H^\tau$ for $\tau=\mathrm{Ad}(g)$. It inverts $Z$. On each derived factor it has form
$$
                  \tau(d)=B d^{-t}B^{-1}
$$
where $B$ is monomial of transposition permutation. This follows from the signed action on differences and the fact that an automorphism fixing the diagonal torus pointwise is diagonal inner. There is no permutation of the derived factors.

**The moving pair is genuinely nondegenerate.** Let $\alpha$ be the difference of the two exchanged letters in a block. Then $\alpha(g^2)$ has infinite order. Here $g^2$ lies in $T$ and corresponds on $W_M$ to a Frobenius at a prime $\mathfrak P$ over $v_p$, up to inertia. Finite markers contribute only roots of unity. To see the valuation directly, take $\mathfrak P^n=(\gamma)$ and identify the distinguished infinity embedding with the inclusion of $M$ into $\mathbf C$. On $W_M$ the angular factors evaluate, up to reciprocity inversion, as the monomials in $i^{-1}\gamma/\overline{i^{-1}\gamma}$ with vector exponents $h\rho(i)v$ for $i\in\mathrm{Gal}(M/F)$. The conjugate ideals are over the other prime of $F$ since $p$ splits there. At $\mathfrak P$ exactly the decomposition group $\{1,r\}$ contributes, where $r$ is the signed transposition in this action. The valuation paired with $\alpha$ therefore has absolute value
$$
                 nh\,|(\alpha,v+\rho(r)v)|=2nh\,|(\alpha,v)|>0.
$$
We used that the signed transposition fixes $\alpha$. This computation works separately in both triples.

On the two moving letters $BB^{-t}$ has diagonal entries $t,t^{-1}$, and on all other letters it is identity. The scalar of its adjoint on the moving difference is $t^2$ or its inverse. Consequently $t\ne\pm1$. The isometries $d B d^t=B$ commute with $BB^{-t}$, hence preserve the two lines and the remaining space separately. On the lines the scalars are reciprocal, and the remaining form is symmetric diagonal. Determinant one gives
$$
              L^\tau=(\mathbf G_m\times \mathrm{SO}_{k-2})^b ,
$$
with $\mathrm{SO}_1=1$. In particular the kernel is connected. Without the valuation argument, the component calculation still follows by grouping reciprocal eigenvalues and using symplectic and special orthogonal factors at $-1$ and $+1$. The valuation specifies the actual identity component.

**Surjectivity and splitting.** Projection sends $H^\tau$ to $Q[2]$. Lift a point there to $z\in Z$, with $z^2\in C$. In a derived factor write this square as $cI$. Choose a scalar $r_0$ with $r_0^2=c^{-1}$. Its $k$th power is $\pm1$. Set $d=r_0 I$ and if necessary negate one fixed-letter entry to obtain determinant one. There is always a fixed letter. Then $\tau(d)=c d$ and $d^2=c^{-1}I$. Thus $zd$ is fixed and has square one. This proves surjectivity, and
$$
 \pi_0 Z_{E_8}(q_v)=Q[2],\qquad
 i_v:A\longrightarrow Q[2],\quad z\longmapsto zC,\qquad
 \ker i_v=C[2].
$$
The determinant correction would require a different check for a permutation with no fixed letter. It is legitimate for every transposition here.

For odd $k$ the central subgroup $A$ maps isomorphically to $Q[2]$, giving the full direct product $L^\tau\times A$. For even $k$ there is one block. Choose a complement to $\mu_2$ in $A$. It supplies $a-1$ central components. For the missing component choose $z^2=c$ a primitive generator of $\mu_k$. Then $r_0^k=-1$, so the remaining involution above acts on the symmetric space by conjugation by one reflection and fixes the reciprocal torus. Together with $\mathrm{SO}_{k-2}$ it gives the full orthogonal group. This proves the formula in the introduction, including the disconnected $\mathrm O_2$ case at 9689. In particular the scalar $-I_k$ lies in the identity component. In reversed eight it is the entire nontrivial global symmetry. The local group there is $\mathbf G_m\times\mathrm O_6$ and the component map is zero.

## 4. Controls at the other places

At an unramified finite place the single semisimple Frobenius has connected centralizer by Steinberg. The regular complex circle has torus centralizer. At the original quadratic markers of [P §2][P] the rational prime splits completely in $J$. For the root $d=e_7-e_8$ through six letters or $d=(1,\dots,1)/2$ in seven letters the inertia centralizer is $(E_{7,\rm sc}\times\mathrm{SL}_2)/\mu_2$ diagonally. The perpendicular system and the two roots $\pm d$ give this root system. Both lattices are primitive, with product of index two. A second component for Frobenius in the quotient would require a lift conjugate to its translate by the nontrivial kernel. Its $\mathrm{SL}_2$ trace would vanish. But Frobenius fixes the root $d$ and acts on that line by a scalar of infinite order. Indeed the same valuation calculation on taking the residue-degree power gives $nh\,|\mathrm{Dec}(\mathfrak P)|\,|(d,v)|$ in absolute value since the decomposition group is even. Trace zero would give scalar $-1$. Thus this marker has no second label.

For the original reversed marker $s/2$ the inertia centralizer has type $D_8$, so the last trace argument cannot be copied. Instead let $U$ be the connected closure of the powers of the toral residue-degree power of Frobenius. The valuation vectors above, now taken at every conjugate prime over the chosen place, are proportional to
$$
             \sum_{r\in\mathrm{Dec}(\mathfrak P)}
                        \rho(r)\rho(i)v \qquad (i\in S_8).
$$
Indeed the indices carrying $i^{-1}\mathfrak P$ to the chosen valuation run through a left decomposition coset in the monomial formula. Any torus character annihilating $U$ takes a torsion value on that power, hence annihilates every valuation vector. The orbit spans the whole space, so the averaged vectors span the decomposition-fixed space. This contains $s$ since the prime splits in $J$. Thus $U$ contains the $s$-circle. Any simultaneous centralizer lies in its Levi $H=Z_{E_8}(s)$, and Frobenius itself lies there. Conversely $Z_H(g)$ centralizes inertia. This is connected since $H_{\rm der}=\mathrm{SL}_8$ is simply connected. Explicitly, lift $g$ to $Z\times\mathrm{SL}_8$. A commutator has trivial first projection and so cannot be a nonidentity element of the diagonal kernel. The upstairs centralizer is connected. This gives a singleton also for the original reversed marker.

## 5. Strict index and comparison of insertion weights

The following checks explain exactly how [P][P] and [8][8] enter the spectral calculation. First there is an elementary pointwise rigidity argument. For two pointwise conjugate compact maps on the same source the joint closure is the graph of an isomorphism, since each projection has trivial kernel by closedness of conjugacy. Align a dense generator of the connected torus. Now discrepancies centralize this torus and thus lie in $T$ by regularity. On a translate of the connected torus in the toral kernel, one Weyl conjugator works on an open subset by finite closed cover. Ratios force that element to fix the connected torus pointwise, so it is identity. Discrepancies therefore give a cocycle on $S_k$ with coefficients in $T$.

For the numerical cases through four letters one needs the additional three-cycle test. More generally for $bk\le6$ the vectors $e_i+e_7$ paired with $e_i+e_8$ for $1\le i\le bk$ split off signed permutation lattices, with pure sign complement. For a three-cycle $r$, average $v$ over its powers. The moving triples have equal entries within each triple, with distinct averages different from all remaining entries by binary expansion. The last entry still dominates. The circle in this rational direction therefore centralizes just the Levi of those differences. Multiply a lift of $r$ by a point of this circle so that the closure of the powers of the common cube contains the circle. This is possible by avoiding the countably many character equations nonconstant on the circle. The products are conjugate by the graph property and their conjugator centralizes the cube. Passing to the Levi abelianization puts the discrepancy in $(1-r)T$, the moving sum-zero tori. Hence each sign coordinate and each stabilizer coordinate of a permutation block vanishes on the relevant alternating subgroup by generation by three-cycles. Doubling on a circle kills the residual sign cocycle. Shapiro finishes the permutation blocks.

For seven letters restriction to $S_6$ kills first cohomology by the same lattice splitting, now using perfectness of $A_5,A_6$. Corestriction kills by seven. Multiplying by two each way between the lattice torus and the coordinate torus gives multiplication by four through a module with vanishing first cohomology by Shapiro. For reversed eight the sum of coordinates maps both $\mathbf Z^8$ and $\Lambda$ onto $\mathbf Z$, with common kernel $L_0$ the integral sum-zero lattice. On $A_8$, Shapiro and perfectness give $H^2(A_8,\mathbf Z^8)=H^2(A_7,\mathbf Z)=0$. The two exact sequences first give $H^2(A_8,L_0)=0$ and then $H^2(A_8,\Lambda)=0$. Averaging gives $H^1(A_8,T)=0$, and inflation-restriction reduces to inversion on the fixed circle, again killed by divisibility. Thus there is one strict pointwise class. This last proof specifically requires the reversed lattice.

**Conditional passage to X.** Take the [fixed marked source][mark], its projection to $W_F$, geometric Frobenius and the ordinary map above with trivial Deligne and Arthur actions. By [X 575–609][arth], [610–660][lin] and [707–751][fin], every bounded competitor at its evaluated exterior is pointwise conjugate on the same source. Setting the ordinary variable to one kills the competing Arthur diagonal and hence its group. Compact conjugacy follows by polar decomposition. The markings see the angular circle and the finite permutation quotient. Thus the strict argument applies, and [X 808–840][index] gives just $A$ as $S^+(p)$ since the dual center and the intervening isogeny kernels are trivial. The same index realizes the entire tuple.

All insertions lie in $A$. For each exceptional ideal of rank $r$ in an insertion, it is unique by rank and stable. Its Cartan is a summand for this action. Projection of the regular direction is regular on it, since its roots are ambient roots. Its sign multiplicity is at least $a-(8-r)$. For $k\le6$ this is at least $r-5$. In each ideal's **own universal model** [X 118882–118978][ratio], [linear recovery][lin] preserves the adjoint module, and the [toral bound][flat] leaves derived rank at most five, hence classical types in this simply laced system.

For seven letters the signed standard six-space must be contained in the exceptional Cartan by irreducibility and dimension of its complement. A seven-cycle excludes $E_6$ whose root automorphism order $103680$ is prime to seven. In ranks seven and eight the linear intertwiner transports the fixed space of the connected compact closure. The new connected image is a torus of inner automorphisms, so this fixed space contains a Cartan and equals it by dimension. The sign space is the fixed space on that Cartan of a seven-cycle. The two Weyl orders $126\cdot2^5\cdot6!$ and 240 times that each have seven-part seven. By Sylow conjugacy this space is Weyl conjugate to the coordinate seven-cycle fixed space (in rank seven intersect with the perpendicular to the all-halves root). Exactly the $A_6$ differences vanish. No bracket preservation by a linear intertwiner is assumed.

For reversed eight the nonidentity insertion $s/2$ is congruent to $e_8$ in the original lattice and fixes precisely 112 integral roots of type $D_8$. For the identity insertion project each universal lift to adjoint $E_8$. The exteriors agree there. [Pointwise comparison][fin] and the full-torus graph argument identify the Cartan action, hence the sign line, in every contributing realization. Its Levi is the reversed $A_7$ of §3. Dimension one alone would be insufficient since the unreversed line kills 126 roots of $E_7$.

In all cases assume [X 147669–147691][desc] for the quadratic sign of $J/F$, with the stated diagram coverage of the [auxiliary construction][fields], [quadratic variation][vary] and [local comparison][jets]. We use whole-tuple descent, not a guarded auxiliary-field assertion on our particular source. Combine with the [arithmetic character-flat count][count]. After expanding the inner masses each contributing map in the universal model has the full sign space by equality of multiplicities. Its smaller weight is one by [X 122603–122614][unit], including diagrams. Thus the whole-tuple mass equals the strict reciprocal mass, which has positive denominator by the chosen lift. Every exceptional ratio is one. The [insertion product][ideals] gives $w(p,s')=1$ for every symmetry $s'$. This deduction uses no assertion of uniqueness of lifts in unrelated comparison groups.

## 6. Local compatibility and individual tensors, conditional on X

Fix the neutral pure split marking and a split Chevalley pinning with a single global nontrivial additive character, for example the usual adelic character composed with the trace to $\mathbf Q$. Use its local Whittaker data. There is no choice of central relevance character for $E_8$.

* [X 963–1010][local] takes the full preimage of the parameter centralizer. Here the cover is identity. At each finite place in question $N=0$ and the infinitesimal parameter is bounded. In [X 1171–1248][ordinary] the norm-eigenspace for monodromy is zero by absolute values at Frobenius. The parameter variety has one orbit and every irreducible local system of the indicated component group has the required central weight. Thus the ordinary standards proposition, including the classification and relevance it cites as Proposition 104.6 of its Ramanujan reference, gives an actual irreducible per label on this split group. This is a substantive conditional input. The external label is the dual, unchanged for our sign lines. [X 1820–1833][whit] gives the pinned generic member at the trivial label. The complex packet is a singleton by the ordinary complex correspondence. The unramified tail is spherical.
* For this elliptic ordinary exterior [X 121613–121742][individual] already gives the signed elliptic coefficient with actual local modules. The ordinary sign is one and there is only the strict index of §5. With the weights just proved, a tensor of labels $\eta_v$ therefore has
$$
 m_{\rm disc}=\frac1{|A|}\sum_{x\in A}\prod_v\eta_v(i_v(x))
              ={\bf1}\left\{\prod_v i_v^*\eta_v=1\right\}.
$$
This tests the whole local maps, not just traces of Frobenius. An absent member contributes zero. The [pinned corollary][pin] checks the trivial labels but cannot itself yield the other counts.

The identifications at every transposition place come from the same global quotient $Z\to Q$. Local conjugacy transports them, with no residual inner action on the abelian component group. With $m\ge1$ marks there are $2^{am}$ candidate tensors. The image of the product of restrictions on the dual groups has dimension $a-\delta$, with $\delta=0$ for odd $k$ and 1 for even $k$. Thus $2^{a(m-1)+\delta}$ occur. At even $k$ the additional allowed product character is $zC\mapsto z^2\bmod C^2$ on $Q[2]$, read as a sign. It is independent of the lift and has kernel the image of $Z[2]$. This explains the second allowed label at 9689 and the absence of any label constraint for reversed eight. These are conditional counts of distinct irreducible restricted tensors. No global Whittaker period, local model for the nontrivial enhancement or cuspidality is deduced.

## 7. Independent reproducible check

I ran the finite checks of [P][P] and [8][8], then used the following independent test. The gcd degree counts fixed letters, hence exactly $k-2$ forces a transposition at the indicated unramified primes. The output lists $k,p,x\bmod p,y\bmod p,N,L_{(p+1)/\ell}$. I also factored the octic modulo the two new primes. Its residual quadratics were $t^2-108419t-17444$ and $t^2-206936t-226324$ respectively, alongside six distinct linear factors in each case.

~~~python
from math import isqrt
from sympy import isprime,Symbol,Poly
X=Symbol('X')
fs={3:X**3-4*X+1,4:X**4-4*X**2-X+1,8:X**8-8*X**6+19*X**4+X**3-14*X**2-X+1}
def pell(D):
 r=isqrt(D);m=0;d=1;a=r
 x,z,y,t=1,0,0,1
 while True:
  x,z,y,t=a*x+z,x,a*y+t,y
  if abs(x*x-D*y*y)==1:return x,y
  m=d*a-m;d=(D-m*m)//d;a=(r+m)//d
def test(k,p,l,s):
 D={3:229,4:1957,8:2562938261}[k]
 assert isprime(p) and isprime(l) and (p+1)%(3*l)==0
 assert (s*s+3*D)%p==0 and pow(D,(p-1)//2,p)==p-1
 f=Poly(fs[k],X,modulus=p)
 a=Poly(X,X,modulus=p);g=a**0;m=p
 while m:
  if m&1:g=(g*a)%f
  a=(a*a)%f;m//=2
 assert f.gcd(g-Poly(X,X,modulus=p)).degree()==k-2
 x,y=pell(D);n=x*x-D*y*y
 b=(4*x*x*n-2)%p
 a,c=2,b
 for j in range((p+1)//l):a,c=c,(b*c-a)%p
 print(k,p,x%p,y%p,n,a)
for row in [(3,1553,37,1009),(3,7547,37,5825),(4,9689,19,8578),
 (3,257,43,37),(3,281,47,76),(4,317,53,109),
 (8,352739,5,121825),(8,530177,11,222914)]:
 test(*row)
~~~

[P]: https://github.com/jawest/langlands-atg/blob/313f028ebb2de73317721f4c70210393dfa1f744/research/reductive-reciprocity/FIELD-CUT-E8-PIN-ENHANCE.md
[8]: https://github.com/jawest/langlands-atg/blob/313f028ebb2de73317721f4c70210393dfa1f744/research/reductive-reciprocity/FIELD-CUT-E8-EIGHT.md
[7]: https://github.com/jawest/langlands-atg/blob/313f028ebb2de73317721f4c70210393dfa1f744/research/reductive-reciprocity/FIELD-CUT-E8-SEVEN.md
[N]: https://github.com/jawest/langlands-atg/blob/313f028ebb2de73317721f4c70210393dfa1f744/research/reductive-reciprocity/FIELD-CUT-E8-NATIVE-ODD.md
[mark]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L528-L575
[lin]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L610-L660
[fin]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L707-L751
[ratio]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118882-L118978
[flat]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119294-L119334
[fields]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L145445-L145469
[vary]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L146713-L146741
[jets]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147076-L147113
[desc]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147669-L147691
[count]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119357-L119428
[unit]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L122603-L122614
[ideals]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L120573-L120604
[pin]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121748-L121809
[local]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L963-L1010
[ordinary]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L1171-L1248
[whit]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L1820-L1833
[arth]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L575-L609
[index]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L808-L840
[individual]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121613-L121742
