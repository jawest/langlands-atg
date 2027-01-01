# The boundary of cyclic detection for split $E_8$

## Results

Let $U$ be compact of type $E_8$, $T=V/\Lambda$ a maximal torus, and $q$ the compact coordinate of a bounded ordinary position. Assume the identity component of the compact image closure is a torus $S\subseteq T$ with $Z_U(S)=T$. Let $G\le W(E_8)$ be the Weyl image. Throughout the bound we assume **$G$ abelian and elliptic**, i.e. $V^G=0$. These are the hypotheses of [Abelian fibres, §1](https://github.com/jawest/langlands-atg/blob/5a288de978c398198befeda90161d4f1b871dc95/research/reductive-reciprocity/E8-ABELIAN-FIBRES.md#1-the-exact-fibre-and-its-local-tests).

**The strict whole-tuple fibre and even the strict exterior fibre have size at most 256.** The maximum is attained, subject to the exterior comparison specified below. We do not assume
$$
 Z_U((S^g)^\circ)=Z_U((T^g)^\circ).
 \tag{1}
$$
Nevertheless the strict count can exceed
$$
 |K(G)|,\qquad K(G)=\ker\left(H^1(G,T)\to\prod_{g\in G}H^1(\langle g\rangle,T)\right).
$$
An explicit infinite family over $\mathbf Q$ below has $G=C_4\times C_2$, $S$ of dimension four, $K(G)=0$ and **two** strict classes at the same whole tuple. All local Weyl images in this example are cyclic. The failure comes from conjugators outside $T$.

The finite-group bound is computer-assisted at 2. The passage from an arithmetic exterior to elementwise comparison uses [XXII, lines 707–740](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L707-L740) as a conditional statement, with the [marked tower, lines 528–606](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L528-L606). The construction of distinct Weil maps with simultaneous local conjugacies is independent of this input.

## 1. What survives when the fixed centralizer grows

Let $H$ be the compact image closure. For an elementwise conjugate competitor the joint compact closure is the graph of an isomorphism, since conjugacy is closed and only the identity is conjugate to the identity. Compact conjugators suffice by polar decomposition. Align on $S$ by a dense generator. Corresponding elements now act identically on $S$, so differ by $T$. They agree on $H\cap T$. For a corresponding pair $t,t'$ compare $tu,t'u$ for every $u\in S$. The Weyl conjugators give a finite closed coset cover. One coset has interior and equals $S$. Its Weyl element fixes $S$ pointwise, hence is trivial. Therefore the correction is a cocycle on $G$ and aligned conjugacy divides by exactly torus coboundaries. The Arthur variable is trivial by elementwise comparison. In particular the strict fibre injects into $H^1(G,T)$, with no further normalizer quotient.

For $g$ of order $m$ put $S_g=(S^g)^\circ$, $L_g=Z_U(S_g)$ and $T'_g=T\cap[L_g,L_g]$. For **every** exterior correction one has
$$
 z(g)\in T'_g,\qquad N_g z(g)=0,\qquad N_g=1+g+\cdots+g^{m-1}.
 \tag{2}
$$
Indeed for $h$ over $g$ choose $u\in S_g$ so the cyclic closure of $(hu)^m=h^m u^m$ contains $S_g$, avoiding the countably many character equations trivializing a character nontrivial there. The corresponding powers agree by alignment. A conjugator of $hu$ to its mate must centralize $S_g$. The element $hu$ itself lies in $L_g$, proving the commutator assertion. The norm equation follows from the cocycle law. The first test is independent of the chosen representative because $(1-g)T\subseteq T'_g$.

A useful sufficient test is that the natural map
$$
 (\Lambda'_g)^g/N_g\Lambda'_g\ \longrightarrow\ \Lambda^g/N_g\Lambda
 \tag{3}
$$
be zero, where $\Lambda'_g$ is the coroot lattice of the derived Levi. Indeed $L_g$ is a connected torus centralizer, its Weyl group contains $g$, and its derived torus has that cocharacter lattice by the simple-coroot basis of a Levi in a simply connected group. The two groups in (3) compute cyclic $H^1$ of the corresponding tori by averaging and periodicity, or directly by taking the norm of a real lift. Thus (2) forces cyclic triviality when (3) vanishes.

**Every involution passes the test.** In the root subsystem of $L_g$, a generic vector of $\mathrm{Lie}(S)$ is regular. Its fixed projection belongs to $\mathrm{Lie}(S_g)$ and pairs to zero with this subsystem. Hence $g$ takes the chamber it defines to the opposite chamber. As an element of the Levi Weyl group it acts on simple coroots by minus a permutation. On a fixed basis line the invariant lattice is zero, and on a swapped pair the invariant difference is a norm. Thus the source of (3) vanishes. This proves cyclic detection for all involutions even for nonabelian $G$ and without ellipticity.

For a whole tuple a further test is necessary. At each place one conjugator must work on the full local map. For any chosen cocycle this is precisely the condition that its inflation become a coboundary in the compact group with the local conjugation action. Being a cyclic torus coboundary suffices on a cyclic local Weyl image. The example below checks the other possibilities directly.

## 2. An elliptic example with a larger fibre

Use the Euclidean model
$$
 \Lambda=D_8\cup(\mathbf1/2+D_8),\qquad
 D_8=\{x\in\mathbf Z^8:\sum x_i\equiv0\bmod2\}.
$$
Here $e_i$ are unit vectors, indexed from 1. Take
$$
 g x=(-x_2,x_1,-x_3,x_4,-x_5,-x_6,x_7,x_8),\qquad k=-1.
$$
These belong to $W(D_8)$ and generate $G=C_4\times C_2$. Use the connected subtorus with Lie space
$$
 \langle e_1,e_2,\ e_3+2e_5+4e_6,\ e_7+2e_8\rangle .
$$
It is stable and regular. The half-roots see the first plane, and the integral roots $\pm e_i\pm e_j$ cannot vanish on all four generators. For $g$ the fixed line of $S$ leaves the $D_6$ on coordinates 1 through 6, whereas $T^g$ has connected fixed space on 4,7,8. In particular (1) fails. For $gk$ the fixed line leaves $D_5$ on the complement of 3,5,6.

Consider the torus cocycle
$$
 z(g)=[-e_4/2],\qquad z(k)=[(e_3+e_5+e_6)/2].
 \tag{4}
$$
The norm relations hold and $(1-k)z(g)=(1-g)z(k)$ modulo $D_8$ by even parity. It is nontrivial even on $\langle g\rangle$. The fixed coordinates $4,7,8$ of a lattice vector must be simultaneously integral or simultaneously half-integral. The displayed value fails this test. On $g^2$ its value $[-e_4]$ has integral fixed coordinates and is cyclically trivial. On $gk$ and $g^3k$ the fixed coordinates $3,5,6$ are all half-integral. On $g^2k$ the fixed coordinates $1,2$ are integral. Inversion has no fixed direction. These are all cyclic tests other than $g^{\pm1}$. Projection to any of the indicated proper coordinate sets allows parity adjustment on an omitted coordinate.

### Exhaustion before construction

Normalize a general cocycle by killing its value on $k$ by doubling. The remaining $x=z(g)$ lies in $T[2]$ by commutation, satisfies $N_gx=0$, and is taken modulo $(1-g)T[2]$. Write $y=x+gx$. The involutions require the projections of $y$ to $3,4,5,6,7,8$ and to $1,2$ to be lattice projections. For $gk$ the commutator test in the displayed $D_5$ requires $x$ to be a lattice projection on $3,5,6$, and for $g$ the $D_6$ test requires this on $7,8$. To impose cyclicity at $g$ strengthen the latter test to $4,7,8$. In each case the projections refer to **real lifts** modulo the projected lattice.

The final small loop in §7 gives 256 two-torsion points, eight residual translations, 128 values after the norm and involution tests, 16 after both Levi tests, and eight after full cyclicity. Hence $K(G)=0$ and there are at most two exterior classes. The zero class and (4) exhaust the possible classes if both are realized locally.

## 3. Simultaneous global lifts and local conjugacy

### Finite coordinate

Use the homomorphism $\mathrm{Spin}(16)\to U$ integrating the $D_8$ root subsystem. Its torus lattice changes from $D_8$ to $\Lambda$. In plane coordinates the spin kernel over $\mathrm{SO}(16)$ is generated by $[e_4]$, still nonzero in $T$. On eight complex coordinate planes take the real orthogonal transformation
$$
 (v_1,\ldots,v_8)\longmapsto
 (\bar v_2,v_1,\bar v_3,v_4,\bar v_5,\bar v_6,v_7,v_8)
$$
and simultaneous complex conjugation on all eight planes. Both have determinant one. Take spin lifts $w,Y$. Their Weyl actions are $g,k$. Put $t=[(e_4+e_7)/4]$, $X=t w$ in multiplicative normalizer notation.

The first orthogonal map has one quarter-turn on the two imaginary axes of the swapped planes and four negative real eigenlines (one from the real swap and three conjugations). Thus $w^4=[e_4]$ in additive central coordinates by the spin double cover. Also $Y^2=1$ since it negates eight axes. The two orthogonal maps commute. The commutator of their lifts is the central sign, since the first acts with determinant $-1$ on the eight imaginary axes whose Clifford product gives $Y$. Consequently
$$
 X^4=[e_4],\quad X^8=Y^2=1,\qquad
 c=[Y,X]=[e_4-2t]=[(e_4-e_7)/2].
$$
Here $4t\in D_8$. The commutator is central in the generated group, of order two and independent of $X^4$. The Weyl projection and these two kernel elements give order 32, with normal forms $X^iY^j c^a$ for $i\bmod8$, $j,a\bmod2$.

Take $F=\mathbf Q(\zeta_{17})^+$ of degree eight, $R=\mathbf Q(\sqrt{137})$, and
$$
 \alpha=47+4\sqrt{137},\quad
 \alpha'=47-4\sqrt{137},\qquad \alpha\alpha'=17.
$$
Both are positive. The field $L=R(\sqrt\alpha,\sqrt{\alpha'})$ is dihedral of order eight over $\mathbf Q$. The two radicals are independent over $R$ by their valuations at the two primes over 17. The swap lifting conjugation on $R$ interchanges the two independent flips. The intersection $F\cap L$ is $\mathbf Q(\sqrt{17})$ since a cyclic quotient of the dihedral group has order at most two. Pair a generator on $F$ with one radical flip, and identity on $F$ with the swap. These pairs respect the shared quadratic field. They generate the fibre product of order 32 with exactly the relations of $X,Y$ above (the commutator flips both radicals). This constructs an actual finite homomorphism $N$ to $U$. Its Weyl field $M$ is the quartic subfield of $F$ composed with $R$.

### Connected coordinate

Choose an integral cocharacter $u$ in the displayed four-space with nonzero projection to each of its three rational irreducible summands (the first plane and the two lines). For instance double the sum of $e_1$ and the two line generators. On the totally real field $M$ take a unitary Hecke character unramified at finite places whose infinite coordinate is
$$
 \exp(2\pi i n\sum_{\sigma\in G}a_\sigma\log|x_\sigma|),\qquad n=1,2,\ldots .
$$
Choose $a$ in the dual of the log-unit lattice in the trace-zero hyperplane so that the weighted orbit sum of $u$ has nonzero projection onto every summand. This is possible by Dirichlet's unit theorem and finite subspace avoidance. Each projected orbit spans its summand and has zero sum, so each forbidden condition is proper. The indexing of the slots can be chosen to give the sum $\sum a_\sigma\sigma u$. The character kills units and its inverse prescription on principal fractional ideals extends to all ideals by divisibility of the circle.

Apply $u$ and corestrict from $W_M$ to $W_{\mathbf Q}$ for the indicated $G$-action on $T$, giving $f_n$. Explicitly choose coset lifts $s_i$ and write $ws_i=s_{wi}h_i$. Sum the character values at $h_i$ in the circles of the cocharacters $(wi)u$. This satisfies the cocycle law by substitution. Form $q_n=f_n N$ and pull back via the Weil projection. The maps are bounded ordinary with trivial Deligne variable. The logarithmic archimedean characters used here are not claimed to be algebraic; this is a boundary example for the Weil formulation, not an example of a geometric Galois system. The real derivative is the indicated weighted sum times $n$, up to the common convention for the exponential. Its $G$-span is the four-space since the three irreducibles are inequivalent and each occurs once. All connected values lie there, proving the claimed connected closure. Derivative norms distinguish the family.

### The exceptional conjugator

In the first four planes simultaneously conjugate the complex coordinates and act identically on the last four. Let $J$ be a spin lift. Its Weyl action negates coordinates 1 through 4. Downstairs it commutes with the orthogonal representative of $g$, so lift discrepancies there are at most the spin sign.

For any image element $a$ above $g^i$, $i$ odd, the fourth torus coordinate relative to $w^i$ is $i/4$ modulo $1/2$ in the explicit lift, since $f_n$ has no fourth direction and $c$ contributes a half. Conjugating by $J$ changes that coordinate by $-i/2$ modulo integers and leaves 7 and 8 alone. Any spin sign projects to an integral shift. Thus the difference from the required correction $z(g^i)$ belongs to $(1-g^i)T$ by the projection test on $4,7,8$. A further torus conjugation realizes the exact correction. This proves elementwise comparison on the exceptional cosets. It also works on any cyclic local image generated by such an element. A further argument is required when the kernel has other local values.

### Whole maps at every place

* Outside $2,17,137$ the finite extension and the torus construction are unramified. A single conjugator on Frobenius suffices. At infinity the Weyl image is trivial.
* At 137 the field $F$ splits since $137\equiv1\bmod17$. At 2 the other radical $\sqrt{137}$ is local, and $2^8\equiv1\bmod17$ gives even exponent in the cyclic degree-eight real quotient (2 is a quadratic residue modulo 17). Thus at these two places the Weyl images lie respectively in $\langle k\rangle$ and $\langle g^2\rangle$. A torus conjugator works on the entire inverse image by §2.
* At 17 the field $R$ splits. Of $\alpha,\alpha'$ the unit has residue $94\bmod17$, a square. Thus locally the dihedral extension adds just $\sqrt{17}$, already in $F$. The finite image is cyclic with generator $X$ or its conjugate up to choice of odd power. In the local Weyl kernel its values belong to $\langle X^4\rangle$, the spin sign. On that kernel the corestriction values have representatives on the line in 7 and 8. Indeed the restriction over $W_M$ is the sum of all conjugated characters applied along the corresponding conjugates of $u$. Group terms by the places over 17, equivalently by the decomposition orbits. Within each orbit the conjugate arguments give identical unramified character values because local conjugation preserves valuation. The cocharacter sum there is a translate of $(1+g+g^2+g^3)u$, supported on 7 and 8. This argument includes inertia. Both $J$ and the adjusting torus element centralize these kernel values. Apply the exceptional conjugator to one lift of a Weyl generator. Together with the kernel this generates the full local image in the required comparison.

It follows that $q_n$ and $q_n^z$ have the same complete local tuple. They cannot be conjugate globally since a conjugator would centralize $S$ pointwise and contradict (4). Thus both the exterior and the whole-tuple upper counts of two are attained. The exterior and whole-tuple arguments were separate, even at the ramified cyclic place.

## 4. The binary bound for the general problem

Write $B$ for an abelian Sylow 2-subgroup and $f=\dim V^B$. Define
$$
 J(B)=\ker\left(H^1(B,T)\to\prod_{b^2=1}H^1(\langle b\rangle,T)\right).
$$
By §1 all exterior corrections restrict into $J(B)$. The table gives the maximal $\log_2|J(B)|$ found in three covering lists. A blank means no entry. The last two lists use a nontrivial permutation image in the chosen frame. A group may have more than one frame.

| List | entries | $f=0$ | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Pure signs | 417198 | 8 | 5 | 2 | 1 | 1 | 0 | 0 | 0 |
| Elementary, permuting | 89826 | 6 | 4 | 2 | 1 | 1 | 0 | 0 | |
| Higher exponent | 31178 | 5 | 5 | 5 | 6 | 4 | 4 | | |

In particular the bounds for $f\ge0,2,4,6$ are respectively $8,6,4,0$ in logarithmic units. The trivial subgroup contributes zero. It matters that the last row tests only involutions. The smaller cyclic kernel would beg the question.

### Coverage

Use the frame coordinates of [The abelian maximum, §§3–5](https://github.com/jawest/langlands-atg/blob/5a288de978c398198befeda90161d4f1b871dc95/research/reductive-reciprocity/E8-ABELIAN-MAXIMUM.md). Here the axes are orthogonal roots of squared length two, indexed 0 through 7, and $\Lambda=\mathbf Z^8+C/2$ for the affine evaluation code $C=\mathrm{RM}(1,3)$. The code is doubly even self-dual, giving the even unimodular rank-eight lattice. All signs and precisely the affine permutations preserve the frame and lattice. The diagram is rigid. The stabilizer index $696729600/(256\cdot1344)=2025$ is odd, so a 2-group preserves some such frame.

The program grows abelian permutation images $E\le\mathrm{AGL}(3,2)$ by adjoining commuting elements of 2-power order, retaining one per affine conjugacy class. Any chain can be transported along with the conjugations. The direct cyclic basis is checked by counting distinct products. Let $A$ be the invariant masks, spanned by point orbits. The sign kernel $D$ lies in $A$. For a permutation basis $p_i$ the lift masks $m_i$ satisfy
$$
 (1+p_i)m_j=(1+p_j)m_i .
$$
Solve these linear equations modulo sign conjugation and temporarily modulo independent additions of $A$. Compute the lift powers at the respective permutation orders. They are unchanged by invariant additions. Enumerate all $D\subseteq A$ containing those powers and restore all independent additions from $A/D$. Since commutations and powers present the projected group, this enumerates all required groups, allowing powers nontrivial in $D$.

### Two computations

For elementary groups $J=K$. A cyclically trivial cocycle can be taken in the syndrome group $(\tfrac12\mathbf Z^8)/\Lambda=\mathbf F_2^4$, column $p_i=(1,i)$. Indeed on the quotient product of circles of period one half, project at one point per orbit on its stabilizer. Cyclic triviality gives zero on the kernel of the sign and the sign quotient has vanishing first cohomology by doubling. After killing this coordinate on the stabilizer, the value at a translate of the basepoint defines a consistent cobounding point by transport. Lift and subtract. The syndrome action comes from permutations. A cyclic value must be supported on moved real directions, which means that its annihilating affine equations are constant on permutation cycles and vanish on negative cycles. On a positive cycle the real signed sum can be made zero exactly for even bit parity by shifting integers. The coboundary columns come from the syndrome group and one quarter-vector per orbit. These suffice since fixed points modulo the half-grid on an orbit either lift from a fixed real line or have only zero and the constant quarter value. The code imposes commutation, powers and all cyclic tests. In the pure sign case evaluation is linear. Fixed dimension counts orbits on which every stabilizer sign is positive.

For higher exponent work on the actual torus. For $l$ generators use $8l$ circle coordinates on $T^l$ in a lattice basis. Form an integer row matrix of commutation equations, power relations and, for every involution $b$, the pairings of its cocycle value with $\Lambda^b$. These pairings cut out precisely $(1-b)T$ by unimodularity. The fixed lattice is generated by integral signed sums on positive cycles and the signed half-lifts of compatible codewords. This follows by first matching the half-pattern and then subtracting integral cycle vectors. The word table uses a normal form with the sign generators first. Generator powers in the sign kernel are evaluated by their existing words.

The solution torus kernel has identity component exactly the coboundaries. Indeed the linearized relations give real cocycles, all coboundaries by averaging, and the actual coboundaries form a connected subtorus of dimension $8-f$. Thus the row rank is $8l-8+f$, and the order sought is the product of the nonzero Smith factors. It is a power of two. Each factor divides the group order by cohomological annihilation, and the Weyl 2-part is $2^{14}$. The routine eliminates odd pivots modulo $2^{16}$, dividing the remaining matrix by two and adding the remaining rank when all entries are even. After a division the retained low bits still suffice, since no true valuation exceeds 14. The inverse Gram matrix used for changing coordinates is checked integrally.

## 5. Odd contributions and their interaction with 2

We bound a set of corrections, without assuming the entire exterior fibre is a subgroup. For any prime $p$ write $G=P\times H$ with $P$ its Sylow subgroup and set $T_H=(T^H)^\circ$. The $p$-primary cohomology injects into $H^1(P,T_H)$ by restricting and applying $\sum_{h\in H}h$. Indeed restriction is injective on this part by corestriction, the norm maps onto the connected fixed torus, and on restricted cohomology followed by inclusion it acts as $|H|$ by commutation. The group $P$ acts without fixed directions on $\mathrm{Lie}(T_H)$ by ellipticity. A cyclic Sylow therefore contributes nothing, since $1-b$ for a generator is surjective there. The same holds when $V^P=0$ for the contributions of **all other primes**, by their norm maps.

We use a dimension estimate. A nontrivial rational character block of a finite abelian $p$-group comes from a character of order $p^a$ and has dimension $\varphi(p^a)$. For a single such torus choose $b$ generating the character image and kill the value there by surjectivity. Commutation puts all remaining values in the fixed group of $b$, of order $\Phi_{p^a}(1)=p$. The normalized cocycle is a homomorphism to that group vanishing at $b$. If $P$ has generator rank $r$, the number of classes is at most $p^{r-1}$ since $b\notin pP$. For $j$ blocks the bound is $p^{j(r-1)}$ by a filtration by connected subtori and the cohomology exact sequence. No integral splitting is needed.

The Weyl order allows odd primes 3,5,7. At 7 the Sylow is cyclic. At 5 the only noncyclic possibility has rank two, consuming all eight dimensions by two cyclotomic blocks, hence contributes at most 25 with no other primary part.

For $P$ at 3 of rank two put $2j=\dim V^H$. There are at most $j$ blocks, including the possibility of order nine. Since $V^H\subseteq V^B$ for the Sylow 2-subgroup $B$, the table of §4 gives

| $j$ | odd bound | binary bound | product bound |
|---|---:|---:|---:|
| 0 | 1 | 256 | 256 |
| 1 | 3 | 64 | 192 |
| 2 | 9 | 16 | 144 |
| 3 | 27 | 1 | 27 |
| 4 | 81 | 1 | 81 |

The $j=4$ row uses $B=1$. For rank at least three one needs more than the dimension estimate.

### Large ternary rank

Use $A_2^4=L$ and glue by the kernel of the ternary syndrome
$$
 s(x)=(x_0+x_1+x_2,\ x_1+2x_2+x_3).
$$
Its two rows span their own kernel and every nonzero glue word has weight three. Thus this again gives $E_8$, identifying a fundamental weight of norm squared $2/3$ with 1 in each discriminant group. The four Coxeter rotations and the cycle of the first three factors give a Sylow group by order $3^5$. In particular a rank at least three abelian subgroup has exponent three, also clear since a primitive ninth-order block plus two independent further blocks would cost ten dimensions.

If its projection to the permutation group is nonzero, the rotation kernel lies in the constant triples plus the fourth axis by commutation. Rank at least three forces that entire kernel. The lift of the permutation has rotation sum zero on the triple by exponent three. Remove its fourth rotation and conjugate by rotations to make the lift a pure cycle. This case is also diagonal in an $A_2^4$ model. Indeed on the triple, the three planes
$$
 (v,\rho^i v,\rho^{2i}v),\qquad i=0,1,2,
$$
where $\rho$ is the Coxeter rotation, are orthogonal and invariant. Each contains a root hexagon from the six minimal weights in $A_2^*$, since the three equal discriminant coordinates glue and the squared norms add to two. Together with the fourth factor these give four distinct rational characters, and $S$ must contain all four planes by regularity and character projection. Hence $S=T$. Alternatively use these planes as the new rotation model. Its glue is a self-dual ternary length-four code with no word of weight one or two, so its syndrome columns are again pairwise independent.

Now suppose $P$ acts by rotations with at least three independent coordinate characters. If one factor is inactive, the three active characters are independent. Each active plane lies in $\mathrm{Lie}(S)$ by regularity and character projection. For $b\in P$, the real space of $T'_b$ in (2) is perpendicular to the fixed part of $\mathrm{Lie}(S)$, hence perpendicular to every fixed active plane. Applying the $H$-norm keeps this perpendicularity. The active sum is the orthogonal complement of $V^P$ and its $b$-fixed part is $H$-stable. The norm image has no component in $V^P$ by ellipticity. Thus the normed cocycle values are supported on moved planes in $T_H$. The generators dual to the three characters move separate planes, so the values are killed by one real coboundary, solving on each moved part in $\mathrm{Lie}(T_H)$ independently. The ternary contribution is zero.

If all four factors are active then $V^P=0$ and no other prime contributes. We give a direct bound of 81 on **all** of $H^1(P,T)$, including the repeated-character case. Write $r=3$ or 4 and $\chi_i$ for the coordinate characters. Project onto $V/L^*$ with kernel $A=L^*/\Lambda\simeq\mathbf F_3^2$ of trivial action. The kernel on cohomology has dimension at most $2r-4$. Indeed the four columns $\chi_i\otimes p_i$, with $p_i$ the syndrome columns, are coboundaries coming from lifts of the four rotation-fixed points generating the respective fixed groups modulo $A_2^*$. They are independent by taking three independent characters as coordinates and using pairwise independence of $p_i$ in the fourth column (immediate also in rank four).

On the quotient each projected cocycle can be represented by a fixed-point-valued homomorphism $\lambda_i$ modulo multiples of $\chi_i$, by the single-block argument. Specifically choose a generator $v_i$ of the rotation-fixed group modulo $A_2^*$ with $(\rho-1)v_i$ representing 1 modulo $A_2$. Such a lift exists by real invertibility and $(\rho-1)A_2^*\subseteq A_2$. Changing the value along $\chi_i$ is a coboundary by surjectivity of $1-\rho$. The commutator equation for any lift to $T$ forces
$$
 \sum_i p_i\otimes(\chi_i\wedge\lambda_i)=0 .
$$
Indeed the commutator defect of the chosen representatives is this expression in $A$, and changing by an $A$-valued cochain cannot alter it for an abelian group with trivial action there. This map has rank at least $2\binom r2$ since for each pair among $r$ independent characters the corresponding two syndrome columns span $A$. The projected image thus has dimension at most $4(r-1)-2\binom r2$. Adding the kernel bound gives four in either rank. The product bound is $3^4$ regardless of possible nonsplitting of the cohomology extension.

## 6. Conclusion and scope

The binary and odd estimates give 256 for the exterior and therefore for every whole tuple under the stated ellipticity and regularity hypotheses. For equality use the [diagonal rank-four family](https://github.com/jawest/langlands-atg/blob/5a288de978c398198befeda90161d4f1b871dc95/research/reductive-reciprocity/E8-FOUR-COPIES.md#5-realization-over-the-rationals), with full connected torus and cyclic decomposition images. The basis masks $177,210,116,232$ have fourteen nonplane four-sets and inversion as nonzero words. All syndromes occur on each mask. The eight quarter columns are independent since a dependence would give glue words supported on a nonplane four-set and on its complement. This gives $2^{16-8}$ classes, with one simultaneous conjugator per local map. Our smaller example shows why simply substituting the cyclic kernel as the fibre would fail.

These are strict counts. The abelian weight conversion, when invoked, uses the additional conditional comparisons in [Abelian fibres, §1](https://github.com/jawest/langlands-atg/blob/5a288de978c398198befeda90161d4f1b871dc95/research/reductive-reciprocity/E8-ABELIAN-FIBRES.md#1-the-exact-fibre-and-its-local-tests), in particular [XXII 119294–119428](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119294-L119428), [147669–147691](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147669-L147691) and [121748–121808](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121748-L121808). The bound here does not resolve general nonabelian fibres, nonelliptic actions, or connected images whose centralizer exceeds the maximal torus.

## 7. Verification

Python 3.10 or newer with NumPy, assertions enabled. The first three output lines give candidate counts and maxima by fixed dimension for the permuting elementary, higher-exponent and pure sign lists. The final check uses ordinary Euclidean coordinates scaled by four, and tests the example independently. The canonical representative records residues modulo four and total modulo eight, minimized over the half-grid shift.

~~~python
from itertools import product,combinations
from collections import Counter
I=range(8)
def span(B):
    L=[0]
    for x in B: L += [v^x for v in L]
    return L
def rank(rows):
    D={}
    for x in rows:
        while x:
            j=x.bit_length()
            if j not in D:
                D[j]=x
                break
            x ^= D[j]
    return len(D)
def bits(m):
    while m:
        x=m&-m
        yield x.bit_length()-1
        m-=x
def mul(p,q):
    return tuple(p[i] for i in q)
def inverse(p):
    return tuple(p.index(i) for i in I)
one=tuple(I)
AG=[tuple(t^x for x in span(B)) for B in product(I,repeat=3)
    if rank(B)==3 for t in I]
assert len(AG)==1344
def cyclic(p):
    L=[one]
    while (q:=mul(L[-1],p))!=one:L.append(q)
    return L
def projections():
    seen={frozenset([one])}
    def visit(E,B):
        yield E,B
        for p,L in powers:
            if p in E or any(mul(p,x)!=mul(x,p) for x in B):continue
            F=frozenset(mul(x,y) for x in E for y in L)
            if F in seen:continue
            for a in AG:
                b=inverse(a)
                seen.add(frozenset(mul(mul(a,x),b) for x in F))
            yield from visit(F,B+[p])
    powers=[(p,cyclic(p)) for p in AG if len(cyclic(p)) in (2,4,8)]
    yield from visit([one],[])
def direct(E):
    L=[one]; B=[]
    while len(E)>len(L):
        p=max((x for x in sorted(E) if not set(cyclic(x)[1:]).intersection(L) and x!=one),key=lambda x:len(cyclic(x)))
        B.append(p)
        L=[mul(x,y) for y in cyclic(p) for x in L]
        assert len(set(L))==len(L)
    return B
def orbits(E):
    return sorted(set(sum(1<<j for j in {x[i] for x in E}) for i in I))
def subspaces(n):
    for r in range(1,n+1):
        for piv in combinations(range(n),r):
            other=[i for i in range(n) if i not in piv]
            for cols in product(*(range(1<<sum(j<i for j in piv)) for i in other)):
                yield [1<<p | sum(((c>>j)&1)<<i for c,i in zip(cols,other))
                       for j,p in enumerate(piv)]
def perm(p,m):
    return sum(1<<p[i] for i in bits(m))
def prod(x,y):
    p,m=x
    q,n=y
    return mul(p,q),m^perm(p,n)
def unpack(x,i):
    return (x>>(8*i))&255
def kernel(rows,n):
    D={}
    for v in rows:
        while v:
            k=v.bit_length()-1
            if k not in D:
                D[k]=v
                break
            v ^= D[k]
    for i in range(n):
        if i not in D:
            x=1<<i
            for k in sorted(D):
                x |= ((D[k]&x).bit_count()%2)<<k
            yield x
def lifts(B,O):
    r=len(B)
    rows=[]
    for i,p in enumerate(B):
        for j,q in enumerate(B[:i]):
            for h in I:
                rows.append(((1<<h)^(1<<inverse(p)[h]))<<(8*j) |
                            ((1<<h)^(1<<inverse(q)[h]))<<(8*i))
    D=[sum((m^perm(p,m))<<(8*i) for i,p in enumerate(B)) for m in [1<<j for j in I]]
    D += [m<<(8*i) for i in range(r) for m in O]
    A=[]
    for x in kernel(rows,8*r):
        if rank(D+[x])>rank(D):
            D.append(x);A.append(x)
    for y in span(A):
        yield [(p,unpack(y,i)) for i,p in enumerate(B)]
def groups(E):
    O=orbits(E)
    B=direct(E)
    for A in lifts(B,O):
        powers=[]
        for a in A:
            x=(one,0)
            for i in cyclic(a[0]):x=prod(a,x)
            assert x[0]==one
            powers.append(x[1])
        for J in [[]]+list(subspaces(len(O))):
            D=[span(O)[j] for j in J]
            if rank(D+powers)>len(D):continue
            R=[0]
            for o in O:
                if rank(D+[o])>len(D):
                    R += [t^o for t in R]
                    D.append(o)
            for t in product(R,repeat=len(B)):
                yield [(one,span(O)[j]) for j in J]+[(p,m^a) for (p,m),a in zip(A,t)]
from functools import lru_cache
import numpy as np
C=span([255,170,204,240])
def half(c):
    return tuple(c>>i&1 for i in I)
base=list(map(half,[255,170,204,240]))+[tuple(2*(i==j) for i in I) for j in [3,5,6,7]]
def addr(x):
    return sum(((sum(a*b for a,b in zip(x,y))//2)%2)<<j for j,y in enumerate(base))
assert rank(map(addr,base))==8
def fixed(p,m):
    Z=[]
    for z in orbits(cyclic(p)):
        if (m&z).bit_count()%2:continue
        v=[0]*8
        i=next(bits(z));v[i]=1
        while v[p[i]]==0:
            v[p[i]]=(-1 if m>>p[i]&1 else 1)*v[i]
            i=p[i]
        Z.append(v)
        yield tuple(2*t for t in v)
    for c in C:
        v=tuple(sum(z[i] for z in Z if any(z[j] for j in bits(c))) for i in I)
        if tuple(t%2 for t in v)==half(c):yield v

id0=(one,0)
A=np.array(base,dtype=np.int64)
@lru_cache(None)
def mat(g):
    p,m=g
    u=A[:,p]*np.array([(-1 if m>>p[i]&1 else 1) for i in I])
    return u@A.T//2
@lru_cache(None)
def fix(g):
    return np.array(list(fixed(*g)))@A.T//2
@lru_cache(None)
def step(g,h):return prod(g,h)
def orderval(M,r):
    d=0
    while r:
        nz=M&1
        if not nz.any():
            assert M.any()
            d+=r
            M=M//2
            continue
        i,j=divmod(int(nz.argmax()),M.shape[1])
        M[[i,-1]]=M[[-1,i]]
        M[:,[j,-1]]=M[:,[-1,j]]
        M=(M[:-1,:-1]-M[:-1,-1:]*M[-1:,:-1]*pow(int(M[-1,-1]),-1,65536))%65536
        r-=1
    return d
def exact(B):
    n=len(B)*8
    Z=np.zeros((8,n),dtype=np.int64)
    H={id0:Z}
    eq=[]
    for j,b in enumerate(B):
        k=len(cyclic(b[0])) if b[0]!=one else 2
        s=slice(j*8,j*8+8)
        for i,a in enumerate(B[:j]):
            L=Z.copy()
            L[:,s]=mat(a)-mat(id0)
            L[:,8*i:8*i+8]=mat(id0)-mat(b)
            eq.append(L)
        L=Z.copy()
        x=id0
        prev=list(H.items())
        for l in range(k):
            L[:,s]+=mat(x)
            x=step(x,b)
            if l+1<k:
                for y,F in prev:
                    R=F.copy()
                    R[:,s]+=mat(y)@inv@L[:,s]
                    H[step(y,x)]=R
        eq.append(L-H[x])
    for x,L in H.items():
        if x!=id0 and step(x,x)==id0:
            eq.append(fix(x)@inv@L)
    f=sum(sum((-1 if m>>i&1 else 1) for i in I if p[i]==i) for p,m in H)//len(H)
    return f,orderval(np.vstack(eq),n-8+f)
inv=np.rint(np.linalg.inv(mat(id0))).astype(np.int64)
assert np.array_equal(mat(id0)@inv,np.eye(8))
def syn(m):
    s=0
    for i in bits(m):s ^= 1+2*i
    return s
@lru_cache(None)
def dual(p):
    return [C.index(perm(inverse(p),c)) for c in C]
@lru_cache(None)
def tests(x):
    p,m=x
    a=[]
    for h,c in enumerate(C):
        if not h or perm(p,c)!=c:continue
        if all(not (m&z).bit_count()%2 for z in orbits(cyclic(p)) if z&c):
            a.append(h)
    return a
@lru_cache(None)
def step(x,b):
    return prod(x,b)
def calc(B,O):
    eq=[]
    H={(one,0):[0]*16}
    exponent=1
    for j,b in enumerate(B):
        p,m=b
        for i,(q,n) in enumerate(B[:j]):
            for h in (1,2,4,8):
                eq.append(((dual(p)[h]^h)<<(4*i))|((dual(q)[h]^h)<<(4*j)))
        k=len(cyclic(p)) if p!=one else 2
        x=(one,0)
        L=[0]*16
        H0=list(H.items())
        for l in range(k):
            L=[w^(v<<(4*j)) for w,v in zip(L,dual(x[0]))]
            x=step(x,b)
            if l+1<k:
                for y,F in H0:
                    t=step(x,y)
                    H[t]=[w^F[v] for w,v in zip(L,dual(x[0]))]
        assert x in H
        exponent=max(exponent,k*(1+(x!=(one,0))))
        eq.extend(L[h]^H[x][h] for h in (1,2,4,8))
    eq.extend(F[h] for t,F in H.items() for h in tests(t))
    cob=[sum((syn(perm(p,1<<i))^syn(1<<i))<<(4*j)
             for j,(p,m) in enumerate(B)) for i in I]
    cob += [sum(syn(o&m)<<(4*j) for j,(p,m) in enumerate(B)) for o in O]
    return sum(all(not m>>next(bits(o))&1 or p[next(bits(o))]!=next(bits(o)) for p,m in H) for o in O),4*len(B)-rank(eq)-rank(cob)
R=Counter();W=Counter()
for E,_ in projections():
    if len(E)==1:continue
    O=orbits(E)
    for B in groups(E):
        if all(step(b,b)==(one,0) for b in B):R[calc(B,O)]+=1
        else:W[exact(B)]+=1
def report(X):
    print(sum(X.values()),{f:max(d for t,d in X if t==f) for f in sorted({t for t,d in X})})
report(R);report(W)
def diagonal():
    H=Counter()
    checks=[[h for h,c in enumerate(C) if h and not c&m] for m in range(256)]
    for B in subspaces(8):
        u=rank(sum((1+2*i)<<(4*j) for j,b in enumerate(B) if b>>i&1) for i in I)
        v=rank(sum(h<<(4*j) for j in bits(idx))
               for idx,m in enumerate(span(B)) if idx for h in checks[m])
        d=4*len(B)-u-v
        H[sum(not any(b>>i&1 for b in B) for i in I),d]+=1
        
    report(H)
diagonal()
from itertools import product
def lat(x):
    return all((i-x[0])%4==0 for i in x) and x[0]%2==0 and sum(x)%8==0
def g(x):return (-x[1],x[0],-x[2],x[3],-x[4],-x[5],x[6],x[7])
def add(x,y):return tuple(a+b for a,b in zip(x,y))
def sub(x,y):return tuple(a-b for a,b in zip(x,y))
def canon(x):
    return min(tuple(i%4 for i in z)+(sum(z)%8,) for z in [x,tuple(i-2 for i in x)])
def test(x,J):
    return any(all(x[i-1]%4==v for i in J) for v in (0,2))
U={canon(x):x for a in (0,1) for x in product(range(a,8,2),repeat=8) if sum(x)%4==0}
print(len(U))
D={canon(sub(x,g(x))) for x in U.values()}
print(len(D))
H=K=R=0
for x in U.values():
    y=add(x,g(x))
    if not lat(add(y,g(g(y)))) or not test(y,[3,4,5,6,7,8]) or not test(y,[1,2]):continue
    H+=1
    if not test(x,[3,5,6]) or not test(x,[7,8]):continue
    R+=1
    if test(x,[4,7,8]):K+=1
assert (len(U),len(D),H,R,K)==(256,8,128,16,8)
assert 47**2-137*4**2==17 and 137%17==1
assert pow(94,8,17)==1 and pow(2,8,17)==1
print("witness verified")
~~~

