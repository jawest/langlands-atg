# An order-three period test for the tetrahedral quartic

**Verdict.** A single additional invariant period with two prescribed mixed evaluations excludes fifteen copies as soon as its squared norm exceeds $2/3$. For three lifts through the sextic fields the equivalent test is a strict inequality on one order-three matrix coefficient. The constant is sharp even for isometric lifts of the entire sextic spaces. Exact agreement of those lifts on the cubic period raises the threshold to **21**, where a coherent countermodel exists. A separate integral criterion forces positive multiplicity in every dimension. None of the new period or lattice hypotheses is established here for an arithmetic source.

## 1. Setting and provenance

Let $K=\mathbf Q[X]/(X^4+2X^2+4X+10)$, let $L$ be its normal closure and write
$$
G=A_4,\quad B=V_4,\quad R=L^B,\quad E_i=L^{\langle i\rangle}\quad(1\ne i\in B).
$$
Indeed the polynomial is Eisenstein at 2, has discriminant $496^2$, and its cubic resolvent $Y^3-2Y^2-40Y+64$ has no root modulo 3. Transitivity and the resolvent force $G=A_4$. The polynomial is $X^4+2(X+1)^2+8$, so conjugation is a double transposition and $R$ is totally real. Fix a generator $s$ of $\mathrm{Gal}(L/K)$, cyclically permuting the three indices. The point stabilizer is maximal and nonnormal.

Take a full (Zariski dense), bounded ordinary arithmetic position for split $E_8$ over $\mathbf Q$, regular integral on the roots. All multiplicities are discrete counts of its restricted pinned member. Write $V$ for the pinned multiplicity space over $L$, $d=\dim V$, $x=m_{E_i}$ and $z=m_K$. Use Hermitian products linear in the second variable.

The starting assumptions are those in [Tetrahedral threshold](https://github.com/jawest/langlands-atg/blob/491765c9b83dd56c56351a961130ac67194b6ac6/research/reductive-reciprocity/E8-TETRAHEDRAL-THRESHOLD.md) and [Product of defects, §§2–4](https://github.com/jawest/langlands-atg/blob/491765c9b83dd56c56351a961130ac67194b6ac6/research/reductive-reciprocity/E8-PRODUCT-OF-DEFECTS.md). We assume the December assertions used below conditionally, including their upstream dependencies. In particular $m_{\mathbf Q}=m_R=1$. Assume a joint unitary deck action with traces $x$ at involutions and $z$ at both classes of three-cycles, and compatible columns
$$
 gw=w,\qquad gv_i=v_{gig^{-1}},\qquad
 \|w\|^2=d,\qquad \langle w,v_i\rangle=\|v_i\|^2=x,\qquad
 \langle v_i,v_j\rangle=1\quad(i\ne j).
$$
We take as given the threshold note's implication that $z=0$ forces $d\ge15$, with $x=3$ and $\dim V^G=2$ at equality. Also $d$ is then an odd multiple of three, by the cyclic congruences. We will use no identification of lower multiplicity spaces with deck invariants.

## 2. One further period

Put $b=(v_1+v_2+v_3)/3$, numbering the involutions cyclically.

**Theorem 1.** Suppose $z=0$ and $d=15$. Every $G$-fixed vector $u$ satisfies
$$
 \|u\|^2=\frac{(5/3)|A|^2-6\operatorname{Re}(\overline A D)+15|D|^2}{16},
 \qquad A=\langle w,u\rangle,\quad D=\langle b,u\rangle.
 \tag{1}
$$
In particular if $A=D=1$ then
$$
 u=-w/12+3b/4,\qquad \|u\|^2=2/3.
 \tag{2}
$$
Consequently a strict excess over (1) implies **$z>0$ or $d\ge21$** if the right side is evaluated as displayed and the same starting hypotheses hold.

*Proof.* At fifteen with absence, the fixed vectors $w,b$ have matrix $\left(\begin{smallmatrix}15&3\\3&5/3\end{smallmatrix}\right)$ of determinant 16. They exhaust $V^G$. Inversion gives (1) and (2). The next odd multiple of three is 21. $\square$

There is a concrete candidate for $u$. On the pinned isotype over $L$ take the diagonal $E_8(\mathbf A_R)$ period over $E_8(R)\backslash E_8(\mathbf A_R)$ whenever defined, smooth it, contract its adjoint with the upper Whittaker functional as in the two-period construction, and average the resulting vector over $G$. This specifies a test conditional on convergence or a compatible regularization. For an unnormalized output $U$ it suffices to verify
$$
 0\ne\langle w,U\rangle=\langle b,U\rangle,\qquad
 3\|U\|^2>2|\langle w,U\rangle|^2 .
$$
Thus an absolute normalization of this new period is dispensable. The diagonal has **four** sheets over $R$. The two colors of quadratic vertices in the manuscript do not supply this diagonal period's norm. Even at the level of algebraic groups the diagonal quotient of four copies by one is not spherical for the product action. Its dimension is $3\cdot248=744$, whereas a product Borel has dimension $4(248+8)/2=512$. An open Borel orbit is impossible. This rules out a direct appeal to sphericity of this quotient, without ruling out a particular global identity.

## 3. A single matrix coefficient and its sharpness

Suppose $r_i\in V^B$ are transported cyclically by $s$, with
$$
 \|r_i\|=1,\qquad \langle w,r_i\rangle=1,\qquad
 \langle b,r_i\rangle=1.
 \tag{3}
$$
For example, one might seek isometries $J_i:V_{E_i}\to V$ intertwining $B$ through $B/\langle i\rangle$, sending the lower Whittaker vector $w_i$ to $v_i$ and the normalized quadratic $R$-column $e_i$ to $r_i$. Here $\|w_i\|^2=x$, $\|e_i\|^2=\langle w_i,e_i\rangle=1$. Isometry gives $\langle v_i,r_i\rangle=1$. The other evaluations in (3) need separate justification, for instance $J_i^*w=w_i$ and $J_i^*v_j=e_i$ for $j\ne i$. No such operators are presumed to come from cyclic return.

**Corollary 2.** Under (3) the case $z=0,d=15$ forces
$$
 \operatorname{Re}\langle r_i,sr_i\rangle=1/2,\qquad
 \|r_i-sr_i\|=1.
$$
Indeed $u=(1+s+s^2)r_i/3$ is fixed by $G$ and its squared norm is $(1+2\operatorname{Re}\langle r_i,sr_i\rangle)/3$. Apply (2). In particular a distance strictly below one suffices to exclude fifteen. If $J_i e_i$ is independent of $i$, the last condition of (3) follows from isometry and the first mixed evaluation suffices.

**Sharpness at fifteen.** Take the module $2\,\mathbf C[C_3]\oplus3\,\mathrm{Std}_{A_4}$ inflated on its first summand through $G/B$. Embed the starting columns using the specified matrix, which has a fixed plane and one pair of nontrivial linear characters. In the unused pair of linear characters take three unit vectors $t_i$ forming a real equilateral triangle centered at zero, transported by $s$. With $u$ from (2) set
$$
 r_i=u+t_i/\sqrt3 .
$$
All mixed products with $w$ and every $v_j$ equal one. The norms equal one and the off-diagonal products equal $1/2$.

This example admits the full isometries just proposed. On each sextic use two trivial lines and the sign of $B/\langle i\rangle$. Map the fixed plane isometrically by $(w_i,e_i)\mapsto(v_i,r_i)$, possible by equality of the two matrices. Send the sign line to the corresponding nontrivial $B$-character in one standard summand, choosing by transport. The standard representation restricts to the three distinct nontrivial characters of $B$. Testing against this orthogonal decomposition gives $J_i^*w=w_i$ and $J_i^*v_j=e_i$ for $j\ne i$. Thus even these adjoint identities and whole-space isometries leave fifteen possible. The missing information is the correlation of two different paths on $e_i$.

## 4. Exact path agreement still permits absence

**Proposition 3.** The bound 21 under exact agreement is sharp for the stated vector, trace and isometry data, even with transitive maps along subnormal towers.

*Proof.* At the top use
$$
 V=2\,\mathbf C[C_3]\oplus5\,\mathrm{Std}_{A_4}.
$$
This has dimension 21, involution trace 1 and order-three trace 0. Choose orthonormal invariant vectors $e,f$. Put $w=e+\sqrt{20}f$ and take every $v_i=r_i=e$. On the sextics and on $R,\mathbf Q$ use trivial lines with their unit vectors. All quadratic paths from $R$ send 1 to $e$. Use zero on the quartics.

For clarity, extend to arbitrary auxiliary fields $T$ by the image $H_T$ of the absolute Galois group in $G$. The spaces for $H=1,C_2,C_3,B,G$ are respectively $V$, a line, zero, a line, a line, with normalizer quotient actions as above. Conjugate labels are identified by transport. For a Galois step $T/U$, $H_T$ is normal in $H_U$ and the action factors through $H_U/H_T$. A deck element represented by $g$ has fixed field indexed by $\langle H_T,g\rangle$. At $H_T=1$ the character check was just made. At $C_2$ the only enlargement is to $B$, at $B$ to $G$, and $C_3$ is self-normalizing. This proves every cyclic trace identity. The assignment preserves the unit counts on totally real and CM fields since the quartics are primitive imaginary non-CM, the sextics have mixed signature, and $L$ contains a quartic.

Along subnormal inclusions use identity maps for unchanged images and between lines, $1\mapsto e$ from a line to $V$, and the unique map out of zero when required. A nonzero line cannot lead through a $C_3$ image along such a tower, since $C_3$ is not subnormal in $G$. Hence these maps compose, commute with transport, and pull upper Whittaker vectors back to lower ones. For involutions acting trivially use the upper Whittaker column, otherwise on $V$ use $e$ for involution images. On lines all columns are the unit and on zero all vanish. The mixed entries are the counts for the subgroup generated by the two images together with $H_T$, since two involutions in $G$ generate at most $B$. This verifies the simultaneous quadratic data on auxiliary fields. $\square$

This is an abstract system. A map for the primitive inclusion $C_3<G$ has deliberately not been imposed. An isometry in that direction would already force occurrence.

## 5. A different sufficient condition for positivity

A useful integral test can avoid constructing any comparison map between multiplicity spaces. Put $Y=V^B$. Then
$$
 \operatorname{tr}(s\mid Y)=\tfrac14\sum_{h\in B}\operatorname{tr}(sh\mid V)=z,
 \tag{4}
$$
since all four elements have order three. This uses a projector, not a descent identification. Use a rational $3$-adic realization of $Y$ with the same character on $\langle s\rangle$, and a stable finite free $\mathbf Z_3$-lattice $M$ spanning it. Abstract realizations exist by equality of the two nontrivial character multiplicities. Arithmetic applications require a lattice with the following actual properties.

**Theorem 4.** Write $N=1+s+s^2$. Assume

1. every $a\in M$ with $Na=0$ lies in $(s-1)M$,
2. there exist $p\in M^s$ and an invariant $\lambda\in M^\vee$ with $\lambda(p)$ a $3$-adic unit.

Then $m_K\ge1$. For instance a coherent normalized period with an integral invariant Whittaker evaluation equal to 1 would supply condition 2 if both descend to this lattice and its dual.

*Proof.* The exact formula is
$$
 z=\dim_{\mathbf F_3}(M^s/NM)
   -\dim_{\mathbf F_3}(\ker N/(s-1)M).
 \tag{5}
$$
Both quotients are killed by three, using $3-N=(1-s)(2+s)$. To see (5), replace $M$ by the finite-index direct sum $M^s\oplus\ker N$, which contains $3M$. The difference of lengths is unchanged by the two-periodic exact cohomology sequence for the operators $s-1,N$. Indeed for a finite quotient $F$ the two cohomology groups have equal order $|\ker(s-1)|\,|\ker N|/|F|$ on $F$. On the fixed summand the difference is its rank. On the other summand the determinant of $1-s$ is $3^k$ for $k$ conjugate pairs of primitive eigenvalues, giving difference $-k$. The sum is (4). Condition 2 detects a nonzero class modulo norms since $\lambda(Nm)=3\lambda(m)$. Condition 1 kills the subtractive term. $\square$

This criterion separates two real obstructions. At fifteen $Y$ admits the lattice $\mathbf Z_3[C_3]^2$, with both quotients zero. At 21 the same rational $Y$ also admits the split lattice $(\mathbf Z_3\oplus\mathbf Z_3[\zeta_3])^2$ with $s$ acting by $1,\zeta_3$ on each pair. The two dimensions are now both two. One can take $p=e$ and the coordinate functional on the first trivial line. Thus a unit pairing alone leaves a cancellation. Conversely (2) shows directly that an invariant period with the indicated evaluations at fifteen would give $w=3\sum_i v_i-12u$, contradicting primitivity of $w$ if all these vectors live integrally in one lattice at 3. None of these integrality assertions follows from a complex norm identity.

## 6. Scope of the December inputs

All links below use the specified December revision. These are readings of conditional inputs, without independent verification of the manuscripts.

* [XXVI.A, lines 38810–38872](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38810-L38872) defines fullness and pinned counts, records persistence of density under finite restriction, and gives uniqueness and trivial symmetry at a full exterior. [Proposition 33.4, lines 38910–38929](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38910-L38929) uses total reality and regular root-integrality. It applies to $\mathbf Q,R$. [Cyclic return, lines 10940–10981](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10940-L10981) computes the trace for a bounded ordinary position with unique upper exterior class and trivial upper centralizer. The upper-line converse cannot be applied to a space of dimension 15 or 21.
* [XXVI.A, lines 39119–39258](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39119-L39258) specifies two generating involutions, the cut Whittaker contraction and identity marking. [XXII, lines 130769–130796](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130769-L130796) gives a merged scalar product of local responses under its support and selection hypotheses. [XXVI.A, lines 39730–39805](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39730-L39805) constructs columns from smoothed functionals. These formulas give no operator $J_i$ on a whole lower multiplicity space, and the two-involution formula has no slot for $\langle r_i,sr_i\rangle$.
* A natural restricted test is a full source with zero finite monodromy everywhere, even granting all local normalizations. [XXVI.A, lines 39529–39569](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39529-L39569) still starts with a bounded elliptic **Weil** parameter and unchanged closure, with a regularity condition. [Lines 288–295](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L288-L295) recall the torus identity component for compact Weil image. A finite union of torus translates cannot be Zariski dense in $E_8$. Killing monodromy does not put a full source in this class. [Lines 39812–39835](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39812-L39835) also restrict the extension shapes. The cochain discussion [at lines 40139–40164](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L40139-L40164) counts selected copies in a specified degree with the section's labels. A count of characteristic-zero copies does not imply condition 1 in Theorem 4.
* [XXIII, lines 336–372](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXIII/paper.tex#L336-L372) assumes classical absolute types and a prime exclusion for the normal closure. [XXIV, lines 219–250](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXIV/paper.tex#L219-L250) presents primitive nonnormal base change for globally generic everywhere tempered cuspidal split $E_8$ inputs as one of two assertions equivalent **jointly** to universal strict transfer. Its requested output is an automorphic subquotient with prescribed parameters. The equivalence alone supplies neither that assertion nor the pinned count here.

Thus the restricted test above does not close the argument. The new conclusions are conditional implications and explicit representation-theoretic checks. The open arithmetic steps are a period correlation beyond the quadratic identities, or an integral realization satisfying both tests in Theorem 4. No infinite family of full sources with proven occurrence over this quartic is claimed.

