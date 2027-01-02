# Two Frobenius classes suffice in every length

**Conditional proof for review, 2 January 2027.** This extends the [four-slot test](INNER-SPEH-DEEP-MIXED.md). It is a theorem about the **fixed signed seed** in the [Jacquet–Langlands paper](jl-monodromy/jl-monodromy.pdf), not a density criterion for arbitrary Galois representations. The finite quotient used for the test grows with the length. We do not claim that the bound is best possible.

## Statement

Use the realizations and arithmetic inputs of §1 of the [parity criterion](jl-parity-criterion/jl-parity-criterion.pdf). Thus $G=G_{\mathbf Q,S}$, $S=\{2,3,5,17,\infty\}$, $R$ is the two-dimensional seed, $\varepsilon$ the 3-adic cyclotomic character, and $P=\ker(R,\varepsilon)$. Over a common finite coefficient field $E$ we compare two extensions $V,V'$ of the slots $R(i)$, $0\le i<k$, $k\ge3$, with the prescribed local conditions, including two strings of length $k$ at each of 5 and 17. **Fix** a stable lattice on each side.

Put
$$
 r=\lfloor(k-1)/2\rfloor,\qquad D=1+r+v_3(r!).
$$
Take a finite quotient of the joint **seed and cyclotomic** image. Test the union of the conjugacy classes of the images of
$$
 (I,-1),\qquad (I+N,1),\qquad 0\ne N,\quad N^2=0,\quad N\equiv0\bmod 3^D.
$$
These are actual elements of the seed and cyclotomic image. There is **no** condition on the extension entries. For example, reduce both coordinates modulo $3^{D+1}$ and take $N$ of exact depth $D$. In the rational basis of the [four-slot test, §1](INNER-SPEH-DEEP-MIXED.md), $N=3^D(jS_0+H)$ works: the two summands anticommute and their squares cancel. Section 1 below gives the lift.

**Theorem.** Suppose that on a relative-density-one subset of the good primes in this union the two Frobenius matrices are conjugate by an isomorphism of the two fixed lattices. Then the same is true of **each element of $G$ on those very lattices**. The isomorphism may depend on the element.

In particular the parity classification applies. Odd length gives a global $E$-isomorphism. In even length the only additional possibility is the common parity representation with distinct short odd-to-even Kummer shears of proportional norms. Simultaneous comparison on each whole decomposition group is available on suitable lattices by that classification; this last assertion need not use the prescribed lattices.

| Slots $k$ | Dimension | Sufficient depth $D$ | Example modulus |
|---|---|---:|---:|
| 3, 4 | 6, 8 | 2 | 27 |
| 5, 6 | 10, 12 | 3 | 81 |
| 7, 8 | 14, 16 | 5 | 729 |
| 9, 10 | 18, 20 | 6 | 2187 |

**Additional inputs.** Use the [signed rational form](INNER-SPEH-THREE-FIELDS.md) and [special inertia derivatives](INNER-SPEH-RELATIVE-RANK.md) as in the four-slot note. In one boundary case below, if all adjacent steps split and the first odd bridge at distance $d\ge3$ has a nonzero trace-free part, assume $\dim_E H^1(G,(\mathrm{Ad}^0R)(d))=1$. It suffices to have $H^2=0$ there, by Euler characteristic, absence of invariants and the one-dimensional minus space. For $d=3$ see §9 of the paper; for higher odd $d$ this uses additional signed input, not merely the paper's cup calculation (see [unit](INNER-SPEH-UNIT-DEPTH.md), [nonunit](INNER-SPEH-NONUNIT-DEPTH.md) and [two-weight](INNER-SPEH-TWO-WEIGHTS.md) calculations). We keep this dependency explicit.

For instance, at $k=5$ test just the two classes of $(I,-1)$ and $(I+27(jS_0+H),1)$ modulo 81. Neither class is the identity. If a good Frobenius matrix somewhere distinguishes the two lattices, then a positive proportion of primes in this small union already do: failure is visible in a finite quotient. The conclusion concerns integral similarity, not just the characteristic polynomials, which agree from the outset.

The proof has two distinct problems. First we must find a lift of the unipotent with **both** sets of extension entries zero. Then we must turn a rational change of basis into an integral comparison without assuming the lattices split into slots. The first costs digits. The second uses a different graph, drawn only from trace-free blocks.

## 1. Removing both sets of extension entries

By [finite Chebotarev and compactness](INNER-SPEH-DETECTING-PROGRESSIONS.md), comparison holds at every element over the tested classes. Work in the compact joint image of $(R,\varepsilon,V,V')$. Use the complement argument of [the four-slot test, §1](INNER-SPEH-DEEP-MIXED.md): the residual kernel $K$ is pro-three, and the wild dihedral group $\Delta$ and a commuting parity sign $d_-$ act in graded coordinates. There is a complement-fixed $s\in K$ with scalar seed and $\varepsilon(s)=4$. Diagonalize it by filtered changes commuting with the complement; the $k$ graded eigenvalues are distinct. Transport both original lattices under all changes of coordinates. Write
$$
 V=L T_0,\qquad V'=L'T_0,\qquad T_0(g)=\mathrm{diag}(\varepsilon(g)^iR(g)).
$$
Here $L,L'$ are lower block unitriangular and $L(s)=L'(s)=I$.

On $K^1=K\cap\ker\varepsilon$ the seed belongs to the signed rational determinant-one principal group $\mathcal S_1$ of that note; write $\mathcal S_a$ for its depth-$a$ subgroup. The first derivatives span the three rational axes $H,jr_0,jS_0$. For each basis vector lift it to $g\in K^1$ fixed by $d_-$ and a noncentral wild element on the corresponding axis. This uses coprime fixed-point lifting in the **joint** image. Here we used $\Delta$ to diagonalize the derivative space into these axes. The two special derivatives $jS_0-H$ and $-j(S_0+r_0)$ see all three, so their $\Delta$-projections suffice. Only even distances occur. Every block of either correction commutes with $M=R(g)$ since it belongs to the same commutative centralizer of the axis element.

Suppose all distances below $2j$ have been removed, and let $X$ be the distance-$2j$ block matrix of $L(g)$. Modulo greater distances, with a hat denoting repetition on the diagonal,
$$
 V(g^b)=(I+bX)\widehat{M^b},\qquad
 V([s,g])=I+(16^j-1)X,\qquad [s,g]=sgs^{-1}g^{-1}.
$$
The same formulas hold with primes. Now replace
$$
 g\ \longleftarrow\ g^{b_j}[s,g]^{-b_j/(16^j-1)},\qquad b_j=3^{1+v_3(j)}.
$$
Indeed $v_3(16^j-1)=1+v_3(j)$, so the exponent lies in $\mathbf Z_3$ and the power exists by closedness in the pro-three group. This cancels both readings. The commutator has trivial seed; both fixed-point conditions persist. No commutation of different higher corrections has been used.

After $j=1,\ldots,r$, a seed initially $I+3X_0\bmod9$ is $I+3^D X_0\bmod3^{D+1}$ by repeated cubing. The three resulting pure lifts generate every first digit at depth $D$, and their successive cubes do so at all greater depths. Correcting one digit at a time and using compactness gives simultaneous pure lifts of all of $\mathcal S_D$. This includes the required $w$ with
$$
 V(w)=V'(w)=\widehat{I+N},\qquad \varepsilon(w)=1,
$$
and similarly lifts for every seed conjugate of $N$. Conjugating a lift in the filtered group would not by itself preserve purity.

### How sparse is the test?

The example modulus describes **matrix reduction**, not two residue classes of rational primes. For the displayed $N=3^D(jS_0+H)$ reduce the actual joint seed and cyclotomic image modulo $3^{D+1}$. Its order is $16\cdot3^{4D}$. Indeed the residual quotient has order 16. The cyclotomic projection of $K$ contributes $3^D$, with the scalar lift of 4 allowing one to remove any cyclotomic value trivial modulo the cutoff without changing the seed modulo that cutoff: its sufficiently deep powers have scalar seed congruent to one by the determinant. In the exact cyclotomic kernel each of the $D$ seed layers has dimension three over $\mathbf F_3$, by the determinant and signed rational form for the upper bound and by cubing the three first derivatives for the lower bound.

The negative class is central. On the last digit of the positive class only the residual dihedral conjugation matters. Rotation flips both axes; reflection fixes $jS_0$ and negates $H$. The class thus contains four matrices. By Chebotarev this union has density
$$
 \frac5{16\cdot3^{4D}}=\frac5{8\,503\,056}\quad\text{when }k=5.
$$
The positive representative has the same trace, determinant and cyclotomic coordinate as the identity. Those data alone cannot identify this class. The count concerns this particular quotient and representative, not an optimal density or a bound on the first prime.

## 2. Calibrating the two actions

Here are the exact modifications to §§2–4 of the parity proof. Write $P_i$ for the joint kernel on $P$ through distance $i$ and $F_{i,a}$ for the leading entry from $i$ to $i+a$ on $P_{a-1}$. For arbitrary $g_a\in P_{a-1}$ test
$$
 g_{k-1}^{\lambda_{k-1}}\cdots g_1^{\lambda_1} w s^{3^m},
 \qquad \lambda_a=3^{(k-1-a)n}.
$$
For large $m$ these lie in the positive fibre. Distinct graded eigenvalues force lower triangular intertwiners with diagonal blocks centralizing $N$. First take a subsequential limit in $m$ for each $n$. At distance $a$ the equation still contains a commutator with $M=I+N$. Apply trace and trace against $N$ **before** dividing by $\lambda_a$; both annihilate that commutator. Entries from shorter distances are $o(\lambda_a)$ by the finite binomial expansion in Lemma 3 of the parity proof. A single subsequential limit in $n$ gives simultaneously, for $j=i+a$, $F=F_{i,a}(g_a)$ and similarly $F'$,
$$
 \mathrm{tr}(NF')=(u_j/u_i)\mathrm{tr}(NF),\qquad
 \mathrm{tr}(F'MD_i)=\mathrm{tr}(D_jFM),\qquad
 D_i=u_i(I+v_i N).
$$
Compactness bounds intertwiners and inverses uniformly, so $u_i\ne0$. This is **not** a full matrix comparison.

* The conjugates of $N$ span $\mathfrak{sl}_2$ by adjoint irreducibility. Thus a scalar input has scalar output and ordinary trace gives its ratio. Vanishing is detected in both directions. For any nonzero trace-free leading map and any fixed $N$, its pairing is nonzero on some input by equivariance. Hence the same leading graph and the same label equations hold: normalize active steps at $p_*$, hold generic higher inputs fixed and divide the ratios for $p$ by those for $p_*$. Each higher ratio cancels.
* The consecutive-step commutator is scalar, so the sum-and-difference argument of Lemma 4 is unchanged. Its three-step commutator only needs detection of nonvanishing. The local string calculations there are unchanged. Thus variation is impossible for odd $k$, and otherwise it can only occupy one parity of steps.
* To align a distance-two edge across an inactive step we need more. For $v\in P_1$ test $v d_- \tau_T^{3^m}s^{3^m}$ on the negative fibre, where special inertia has seed $I+T$ or a conjugate thereof. The diagonal blocks centralize $T$. In the limit adjacent entries vanish and signs at the two endpoints agree. Thus $F'_{i,2}(v)=D_{i+2}F_{i,2}(v)D_i^{-1}$ in full. The determinant and nilpotent pairing argument of §2 of the parity proof gives a constant multiplier for each nonzero trace-free distance-two map. One generic **positive** test at $p_*$ realizes all these multipliers at once. A single slot rescaling therefore aligns the calibrating graph without disturbing the pure lifts.
* Where the ratios are now one, vary $N$ to recover the trace-free parts. Sum the eight wild conjugates of the input to recover the scalar parts from a scalar value. Generic comparisons extend by adding arbitrarily small multiples of generic witnesses and passing to a limit with bounded intertwiners and inverses. The trace equation alone at a nonscalar input would not suffice.
* If no adjacent step survives, this aligns each parity separately. At the first odd leading edge, all lower odd entries vanish globally by weight descent, so its entries are genuine cocycles. A surviving trace-free part has constant multiplier by the extra dimension-one input above. If only the scalar part survives, use the scalar odd dimension-one input instead. One relative scaling aligns the two parities. With no odd edge, no relative scaling is needed.

Consequently weight descent and the factorization in §4 of the parity proof give either literal equality of the normalized actions or
$$
 L=(I+cJ)U_0,\qquad L'=(I+c'J)U_0,
 \qquad [U_0(g),J]=0,\quad J^2=0,
$$
where $J$ is the short scalar shift on the odd steps, $U_0$ is even and common. We need no norm calculation at this point. All calibrations after choosing $s$ were slot scalings. This matters: a positive-weight coboundary zero at $s$ vanishes, so descent gives equality in these actual coordinates, not just an unspecified abstract isomorphism.

## 3. A second graph: only the trace-free blocks

The lattices can mix different slots. A global rational isomorphism, even if available, does not solve this problem. Fix a target $g$ with $e=\varepsilon(g)$ of infinite order. We construct an integral intertwiner just for this target.

Let $\mathcal P$ be the image of $P$ under $(V,V')$, and let $\mathfrak p$ be the $\mathbf Q_3$-span of its logarithms. Logarithms and exponentials are finite. This is a Lie algebra: for actual logarithms $X,Y$, the logarithm of the commutator of $\exp(3^nX),\exp(3^nY)$ divided by $3^{2n}$ tends to $[X,Y]$, and the span is closed. Moreover $\mathcal P$ contains a neighborhood of identity in $\mathcal U=\exp\mathfrak p$. Choose a basis $X_i$ of actual logarithms. The map
$$
 (t_i)\longmapsto\log\left(\prod_i\exp(t_iX_i)\right)
$$
has invertible derivative at zero, and 3-adic integer powers remain in the compact group. In the chosen basis the map has the form $t\mapsto t+B(t)$ with $B$ polynomial of order at least two. On a sufficiently small closed integral ball $B$ is strictly contracting, so $t\mapsto y-B(t)$ has a fixed point for every $y$ in that ball. This argument concerns the **paired** image, not its projections.

Let $\delta_z$ scale each distance $a$ by $z^a$. Conjugation by $s$ gives $\delta_4$, whose eigenvalues in distinct distances are distinct. Hence $\mathfrak p$ is graded over $\mathbf Q_3$. Wild averaging gives a splitting $\mathfrak p=\mathfrak a\oplus\mathfrak b$ into seed-scalar and trace-free blocks. In either alternative of §2, **every pair in $\mathfrak b$ is diagonal as a pair**: on $P$ the two logarithms differ at most by $(c-c')J$, which is seed-scalar.

Join two slots if the corresponding block of some member of $\mathfrak b$ is nonzero. Let $\mathfrak i$ be the Lie subalgebra generated by $\mathfrak b$. It is an ideal: $[\mathfrak a,\mathfrak b]\subseteq\mathfrak b$ by taking traces of the individual blocks, and then use Jacobi. Thus $\mathcal I=\exp\mathfrak i$ consists of pairs $(H,H)$ preserving every connected component. Brackets may reintroduce scalar blocks but cannot change these two properties. The scalar summand is a Lie subalgebra since scalar-block matrices are closed under multiplication. The wild projection commutes with the grading, so $\mathfrak a,\mathfrak b$ and the ideal generated by $\mathfrak b$ are graded; $\delta_z$ acts on the quotient for all $z\in\mathbf Q_3^\times$. The scalar Lie subalgebra maps onto $\mathfrak p/\mathfrak i$.

Write $\boldsymbol L=(L,L')$. In fact $\boldsymbol L(g)\in\mathcal U$: the pair at $[s,g]\in P$ equals $\delta_4(\boldsymbol L(g))\boldsymbol L(g)^{-1}$. Its logarithm in degree $a$ is $(4^a-1)(\log\boldsymbol L(g))_a$ plus a Lie polynomial in lower degrees. Use induction and the grading. In $\mathcal U/\mathcal I$ solve $A\delta_e(A)^{-1}=\boldsymbol L(g)\bmod\mathcal I$ successively by degree: the coefficient is $1-e^a\ne0$. Lift the solution to $\boldsymbol U=(U,U')\in\exp\mathfrak a$. Since its blocks are seed-scalar,
$$
 U^{-1}V(g)U=H T_0(g)=U'^{-1}V'(g)U'
$$
for some $(H,H)\in\mathcal I$. Neither $U$ nor $U'$ need be integral.

## 4. Forcing the correct changes of scale

There is a common $(W,W)\in\mathfrak b$ with each edge block $W_{ji}=w_{ji}N$ nonzero and every other block zero. Indeed each nonzero homogeneous coordinate is stable under the graded seed action: conjugate by a filtered group element and project back to that degree. Some value pairs nontrivially with $N$ because the seed conjugates of $N$ span the trace-free matrices. Avoid the finitely many kernels by a rational linear combination. Then apply $\mathrm{Ad}(w)+\mathrm{Ad}(w^{-1})-2$ to the pair. Blockwise it gives
$$
 (I+N)Y(I-N)+(I-N)Y(I+N)-2Y=-2\mathrm{tr}(NY)N.
$$
In particular $W^2=0$. An empty graph allows $W=0$.

Set $e_m=4^{3^m}$. Shrink $W$ by one common nonzero factor $3^b$, $b$ a sufficiently large positive integer. For all large $m$ the pair
$$
 \boldsymbol U\exp((W,W))\delta_{e_m}(\boldsymbol U)^{-1}
$$
belongs to $\mathcal P$: it belongs to $\mathcal U$ by grading and tends to the conjugate of $\exp((W,W))$ by $\boldsymbol U$, which can be put in the open neighborhood from §3. Thus a **single** $p_m\in P$ realizes the pair. Testing $p_m w s^{3^m}$ on the positive fibre compares
$$
 U B_m U^{-1},\qquad U' B_m U'^{-1},
 \qquad B_m=\exp(W)\widehat{I+N}\,T_0(s^{3^m}).
$$

Let $Q_m$ be a lattice isomorphism giving that comparison, so $C_m=U'^{-1}Q_m U$ commutes with $B_m$. It is lower triangular by spectral separation. Its blocks all lie in $\mathcal C=E[I,N]$: the diagonal blocks do, and at each subsequent distance the Sylvester equation has a unique solution since its two spectra are disjoint. Conjugation by $I+N$ preserves this equation by induction, hence fixes the solution. Apply the ring map $\pi:uI+vN\mapsto u$ blockwise. Since $\pi(B_m)$ is diagonal with distinct entries, $\pi(C_m)$ is diagonal **before** passing to a limit.

Take a convergent subsequence of $Q_m$ in the compact space of isomorphisms of the original transported lattices. The target $g$, hence $U,U'$, stays fixed. The limit $C_*$ commutes with $\exp(W)$ since it commutes with the repeated unipotent. Write $D_*=\pi(C_*)=\mathrm{diag}(u_i)$. In $C_* W=W C_*$ the nilpotent parts of all blocks of $C_*$ drop out because $N^2=0$. Thus $(u_j-u_i)w_{ji}=0$ at every edge. This makes $D_*$ constant on components, so it commutes with $H$ as well as $T_0(g)$.

Average $Q_*$ over **wild inertia alone**. This preserves integrality between the two lattices because the group has order eight. It takes each block to half its trace times identity, giving precisely
$$
 Q_{\mathrm{av}}=U'D_*U^{-1}
$$
with seed-scalar blocks understood. This intertwines $V(g),V'(g)$ by §3. It is still an isomorphism:
$$
 \det Q_{\mathrm{av}}=\prod_i u_i^2=\det Q_*,
$$
since the diagonal blocks of $C_*$ are $u_i I+v_i N$. Hence $Q_*^{-1}Q_{\mathrm{av}}$ is an integral endomorphism of determinant one. Averaging over the parity sign too could erase required odd entries.

This proves the assertion at the chosen $g$. Such targets are dense by multiplication by arbitrarily deep powers of $s$, so closedness finishes the proof. The norm condition and simultaneous local conclusion now follow from the parity criterion itself.

## 5. What the bound measures

Even in the commuting linear model, an integral polynomial $f$ in conjugation by $s$ killing weights $16,\ldots,16^r$ (successive powers of 16) is divisible in $\mathbf Z_3[X]$ by $\prod_{j=1}^r(X-16^j)$, by monic division at distinct roots. Its value on weight one therefore has valuation at least $r+v_3(r!)$, attained by the product. This explains the cost in §1. It is **not** a lower bound for all arithmetic constructions or for the detection problem.

The [mixed counterexample modulo nine](INNER-SPEH-MIXED-NINE.md) uses a different positive class, with a nonzero first derivative. The positive class here reduces to identity modulo nine. No failure is repaired by shrinking the same failing set of primes. The proof above is on paper; the Lean modules in the [reading guide](INNER-SPEH-READING-GUIDE.md) cover individual steps only.
