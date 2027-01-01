# Every power of two through 256 for one Weyl quotient of split $E_8$

## Result

Fix the four sign masks $177,210,116,232$ of [Four copies, §4](https://github.com/jawest/langlands-atg/blob/6e6e0a5b869e439c14c65896642a5a5f6a91dc1c/research/reductive-reciprocity/E8-FOUR-COPIES.md). There is **one** multiquadratic field $M/\mathbf Q$ with this labeled Weyl quotient such that, for every $0\le d\le8$, there are infinitely many bounded ordinary elliptic Weil positions with exactly
$$
                     2^d=1,2,4,8,16,32,64,128,256
$$
strict classes at their respective complete local tuples (one count for each $d$). The identity component of the compact image closure is a full maximal torus. The infinity types are regular and algebraic, and can be the same across the nine examples at each family index. The Weyl representation, its finite normalizer lift and the eight noncyclic decomposition groups are fixed throughout.

**Conditional spectral conclusion.** Under the December XXII exterior and weight inputs specified in §7 these are exactly the discrete multiplicities of the pinned tensor for a fixed pinning and additive character. Each strict class has sixteen symmetries. The primitive mass is $2^{d-4}$. No statement about a canonical basis of the copies is needed.

There is a distinction between full global regularity and local regularity of the image of the Weyl kernel. If every noncyclic place is required to contain a regular element in that kernel image, the possible exponents, allowing the multiquadratic field to vary, are exactly
$$
                            0,1,2,3,4,6,8 .
$$
We realize these with regular kernel tests alone. To get 32 and 128 we allow a local centralizer with one extra pair of roots. In the fixed-field construction two root pairs can also make an entire local condition automatic. We compute these nonabelian local tests explicitly instead of replacing them by restriction in abelian cohomology.

The inputs from [Abelian fibres, §§1 and 4](https://github.com/jawest/langlands-atg/blob/6e6e0a5b869e439c14c65896642a5a5f6a91dc1c/research/reductive-reciprocity/E8-ABELIAN-FIBRES.md) are the whole-map conjugacy criterion and the regular principal-unit idea. The new steps are a decomposition of the obstruction by four planes, local control of a single binary equation, simultaneous finite globalization, and an algebraic infinity type with the correct lift of complex conjugation.

## 1. Four independent restriction maps

Let $U$ be the compact group of type $E_8$ with compact Cartan $T=V/\Lambda$. In the orthogonal root basis $e_0,\ldots,e_7$ of squared length two put
$$
 C=\mathrm{RM}(1,3),\qquad \Lambda=\mathbf Z^8+\tfrac12 C,\qquad
 P=\mathbf F_2^8/C\subset T,\quad [b]\longmapsto b/2.
$$
Here $C$ consists of affine functions on the eight binary triples. Write $p_i=(1,i)$ in low-bit-first notation, encoded as $1+2i$. The syndrome $\sum b_i p_i$ identifies $P$ with $\mathbf F_2^4$ by self-duality of $C$. The roots are the signed axes and the signed half-sums on affine planes. Let $G=\mathbf F_2^4$ with vectors encoded by integers $0,\ldots,15$. Write $m(g)$ for the XOR of the indicated rows in the opening sentence, also viewed as its support. Thus $m(15)=255$ is inversion. Every other nonzero mask is a nonplane four-set, and its four syndrome columns form a basis. All coordinates have distinct nonzero sign characters.

Use additive torus notation. Set
$$
 K=\ker\left(H^1(G,T)\longrightarrow\prod_{g\in G}H^1(\langle g\rangle,T)\right).
$$
For this particular action
$$
 K=\mathrm{Hom}(G,P)\big/\{g\mapsto[t\cap m(g)]:t\in\mathbf F_2^8\}.
 \tag{1}
$$
Indeed a cyclically trivial value lifts to a vector supported on its mask. For each coordinate choose one mask flipping it and use a single coboundary to zero that coordinate of its chosen lift. Two masks flipping the same coordinate have sum fixing it, so the cocycle relation makes the two entries equal modulo $\tfrac12\mathbf Z$. The normalized values are therefore in $P$, fixed by all signs. Conversely every syndrome is supported on every nonzero mask. A coboundary with values in $P$ comes from a torus element with all coordinates in $\tfrac14\mathbf Z$ by full support, giving the displayed denominator. The denominator has dimension eight since a vector in its kernel is a codeword by inversion and restricts to codewords on a nonplane mask and its complement, necessarily zero.

For $a,b$ spanning a plane not containing inversion set $A=m(a), B=m(b)$. Their intersection has size two by the weight of their sum. For a syndrome $x$ let $R_A(x)$ be the unique binary representative supported on $A$. Define
$$
 d_{a,b}(f)=
 \big(R_A(f(a))+R_B(f(b))\big)|_{A\cap B}\in\mathbf F_2^{A\cap B}.
 \tag{2}
$$
It vanishes precisely for a common coboundary on the plane. Indeed the two supported prescriptions for the quarter-coordinate conjugator must agree on their overlap, and this suffices. Both values may be chosen freely, so (2) identifies the local cyclically trivial cohomology with a two-dimensional space. A plane containing inversion has zero obstruction since a noncentral mask and its complement give disjoint prescriptions.

Use the following four ordered pairs. The last column records the change in (2) when one adds $[e_i]$ to $f(b)$ and zero to $f(a)$, in order of increasing $i\in A\setminus B$. Here $[e_i]$ denotes the syndrome of a singleton.

| $(a,b)$ | $A\cap B$ | $A\setminus B$ | Supports of the two changes |
|---|---|---|---|
| $(1,2)$ | $4,7$ | $0,5$ | $\{7\},\{4,7\}$ |
| $(1,4)$ | $4,5$ | $0,7$ | $\{4\},\{4,5\}$ |
| $(1,8)$ | $5,7$ | $0,4$ | $\{5\},\{5,7\}$ |
| $(6,10)$ | $1,5$ | $2,7$ | $\{5\},\{1,5\}$ |

**Restriction lemma.** Together the four maps (2) identify $K$ with the direct sum of these four two-dimensional spaces. The two changes in the last column form a basis, also with the roles reversed.

For the first assertion §8 gives a direct exhaustive proof by counting the preimages of every joint value in the numerator of (1). Each has exactly 256 preimages, equal to the size of the denominator. For the second, writing $p_i$ in the basis on $B$ uses three columns, since its first bit is one and it is not a column of $B$. This triple meets $A\cap B$. Two distinct triples with identical nonempty restriction there would differ by the two positions in $B\setminus A$. Together with the two indices in $A\setminus B$ this would make the symmetric difference $A\triangle B$ a plane, impossible. This proof also works in the reverse order.

## 2. A fixed extension and a finite normalizer lift

Assign the primes in each row the two labels shown, respectively.
$$
\begin{array}{c|c}
 (1009,1097)&(1,2)\\
 (1033,1297)&(1,4)\\
 (1129,3793)&(1,8)\\
 (1489,5081)&(6,10)
\end{array}
$$
All are $1\bmod8$. Two distinct primes are quadratic nonresidues of one another exactly within a row. These finite facts are checked in §8. For a prime $l$ of label $a_l$ write $\chi_l$ for the additive quadratic character of $\mathbf Q(\sqrt l)$ and $\chi_-$ for that of $\mathbf Q(i)$. Take the field cut out by
$$
                \gamma=15\chi_-+\sum_l a_l\chi_l .
 \tag{3}
$$
Equivalently its four radicands are the negatives of the products over the labels with the respective bit set. The labels span, so the four radicands are independent by odd valuations. Every nonempty product has an odd prime of odd valuation. In particular $M$ is disjoint from the 2-power cyclotomic tower. Complex conjugation acts by inversion and $M$ is CM.

At the first prime of each row inertia maps to $a$ and an arithmetic Frobenius lift may be taken over $b$, by adjusting it by inertia. This follows from the unramified quadratic residues of all other radicals and local triviality of $\chi_-$. At the mate interchange $a,b$. At two only $\chi_-$ remains, at infinity only conjugation acts, and elsewhere the Weyl image is unramified cyclic.

**The order-four issue.** A negative quadratic character here cannot be the parity of a $\mathbf Z/4$ character since complex conjugation has order two. We lift only the positive prime characters separately. For each $l$ choose $\eta_l$ from the cyclic quartic quotient modulo $l$ with parity $\chi_l$. It is even because $8\mid l-1$. Let $n_i$ be the standard compact rank-one reflection representative for $e_i$. Strong orthogonality gives commuting representatives, with $n_i^2=e_i/2$ in $T$. Put $n_A=\prod_{i\in A}n_i$ and $n_*=\prod_i n_i$. The all-ones word lies in $C$, so $n_*^2=1$. Consequently
$$
 N(w)=n_*^{\chi_-(w)}\prod_l n_{m(a_l)}^{\eta_l(w)}
$$
is a finite homomorphism with Weyl image (3). The negative part is lifted simultaneously by the glue relation. No section of $G$ in the normalizer is assumed.

## 3. Local control at a selected prime

Let $l$ be either prime of a row, with ordered inertia and Frobenius labels $a,b$. Set $E=M_w$, a biquadratic extension of $\mathbf Q_l$. We construct finite local torus cocycles for the given sign action. Choose any subset $I\subseteq A\setminus B$ of size zero, one or two. The resulting local test will allow exactly the span of the corresponding changes in the table.

### A tame cocycle using the glue

Write $\tau,\Phi$ for tame inertia and arithmetic Frobenius generators with $\Phi\tau\Phi^{-1}=\tau^l$, mapping to $a,b$. For each $i\in I$ let $h_i\in C$ be the unique word with restriction to $A$ equal to the singleton $i$. It exists since the complement is also a nonplane basis. It has weight four. Define
$$
 y_i=e_i/4,\qquad
 x_i=\sum_{k\notin A}\frac{h_i(k)}{2(\epsilon_k(b)-l)}e_k,
 \qquad \epsilon_k(b)=(-1)^{{\bf1}_{k\in B}} .
$$
Set the cocycle values at $\tau,\Phi$ to $x_i,y_i$ respectively. As $a x_i=x_i$, the tame relation for the cocycle reduces to
$$
                  (1-a)y_i+(b-l)x_i=h_i/2\in\Lambda .
$$
This proves the relation in $T$. The finite inertia image has order prime to $l$ and all values have finite order, so this defines a continuous finite cocycle on the tame Galois quotient. Sum over $I$. Without the off-mask terms in $x_i$, the proposed singleton half-root error in the relation would not be a lattice vector.

On the axes in $I$ the torus part of inertia is zero for this cocycle, and the Frobenius part is the indicated quarter-coordinate. In $N$, the respective axis factors are odd and even powers of $n_i$. Hence the correction makes Frobenius act by a noncentral order-four diagonal in the rank-one group at each such axis. On the local Weyl kernel its axis factors are central since both inertia and Frobenius parities are even. More explicitly, modulo the rank-one center the two generators act by commuting involutions, so their action factors through the displayed plane.

### A principal-unit test transverse to the chosen axes

In $T[l]$ take
$$
 t=\frac1l\sum_{k\notin I}2^k e_k .
$$
The only roots trivial on $4t$ are $\pm e_i$ for $i\in I$. For an axis this follows by oddness of $l$. For a half-root the pairing before division and scaling is a signed sum of distinct powers of two, nonempty since $|I|\le2$, nonzero by domination and of absolute value at most 255. The group centralizer is connected by simple connectedness, hence
$$
                 Z_U(4t)=T\prod_{i\in I}U_i
 \tag{4}
$$
with $U_i$ the compact root groups of type $A_1$.

Here is a local realization. Take the integral span of a normal basis of $E/\mathbf Q_l$, scaled deeply so that logarithm and exponential identify it with principal units. On that subgroup send the exponential of the scaled $g$-th basis vector to $g t$ and extend linearly modulo $l$. This is equivariant for the four local automorphisms. Extend to the full unit group through a finite quotient by the exponential of $l$ times that lattice and then to $E^\times$ by sending a uniformizer to zero. Use divisibility of the **subtorus generated by the axes outside $I$**, taking the $l$-primary part after extension. Thus the omitted axes stay absent. By local reciprocity and corestriction this gives a finite cocycle over $\mathbf Q_l$. On the specified deep units all four conjugates contribute equally, giving $4t$ on one inertia element over $E$. The tame cocycle and $N$ vanish there. This uses a deep principal unit, so the element may be taken in wild inertia.

The kernel centralizer is bounded above by (4) and contains the indicated $U_i$ since the kernel acts centrally on them. The later algebraic factors in §5 preserve both statements.

### Computing the whole-map test

Two aligned positions differing by $f$ agree on the kernel of the local Weyl projection. A simultaneous conjugator must centralize that image, hence belongs to (4). The torus part contributes a coboundary. The product of the $U_i$ is an embedded direct product since a center relation supported on at most two coordinates would be a nonzero codeword of weight at most two. Its intersection with $T$ is its product Cartan.

For the remaining conjugator in $\prod U_i$, its commutator with the Frobenius lift must lie in that Cartan. In each $U_i$ the diagonal being conjugated is regular, so a conjugator taking it to the Cartan normalizes the Cartan. Modulo torus conjugacy we are left precisely with products of the $n_i$ for $i\in I$. Each $n_i$ commutes with the inertia lift in its axis, and conjugating the Frobenius quarter-coordinate to its negative adds $e_i/2$. It commutes with the other axes. The commutator is trivial on the kernel, so these two calculations give the correction on the entire local group. The local criterion is therefore exactly
$$
 d_{a,b}(f)\in\left\langle R_B(p_i)|_{A\cap B}:i\in I\right\rangle.
 \tag{5}
$$
The dimensions allowed are $0,1,2$. This proves necessity as well as sufficiency of the test. In general the nonabelian local kernel is only a pointed set. Linearity here follows from the rank-one normalizer calculation.

## 4. Simultaneous finite globalization

One cannot freely prescribe finite characters on global units and assume an extension with trivial infinity type. We instead use a finite-module localization argument which permits additional ramification away from the prescribed places.

**Lemma.** For the sign torus (3), finitely many finite-image local Galois cocycles with torsion values can be matched up to local torus coboundary by a single finite global Galois cocycle. One can include a trivial prescription at infinity and at two.

*Proof.* For each primary part take a common exponent $p^s$ and write $A_s=T[p^s]$, $B_s=\mathrm{Hom}(A_s,\mu_{p^s})$ for its Cartier dual, i.e. the character lattice modulo $p^s$ with cyclotomic twist. Take the target exponent $p^m$ with $m=s$ for odd $p$ and $m=s+1$ for two. By finite Poitou–Tate duality the obstruction to matching classes on a finite set $\Sigma$ is pairing with global $H^1(\mathbf Q,B_m)$ classes locally zero outside $\Sigma$. Indeed the annihilator of the projected global image under the finite local pairings consists of the localizations of these classes, by extending the dual tuple by zero. This is the middle exactness of [Milne, Arithmetic Duality Theorems, I §4](https://www.jmilne.org/math/Books/ADTnot.pdf), with Tate conventions at real places. Compare the scalar argument in [XXII](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L124030-L124064).

Every such dual class has a cocycle $b$ factoring through the linear image on $B_m$. In fact Chebotarev on the joint finite affine and linear image gives $b(g)\in(g-1)B_m$ for every $g$, since the affine action has a fixed point for every unramified Frobenius outside $\Sigma$. This forces vanishing on the linear kernel.

For odd $p>3$ choose a Galois element with cyclotomic value 2 modulo $p^m$ and square it. The square acts trivially on $M$ and as scalar 4 on $B_m$. For $p=3$ use scalar $-1$ by disjointness from the 3-power cyclotomic tower, since $M$ is unramified at three and the latter tower is totally ramified there. At two use scalar $-1$ by the disjointness proved after (3). In each case this scalar $u$ is central in the linear image. Subtract a coboundary to make $b(u)=0$, possible by the fixed-point condition. Commuting it with every $g$ gives $(u-1)b(g)=0$. The class vanishes for odd $p$. At two its values are killed by two and hence reduce to zero in $B_s$. Reduction is dual to $A_s\hookrightarrow A_m$. Thus the prescribed classes included at exponent $p^m$ pair trivially with every obstruction. Sum the resulting finite global cocycles over the primes. $\square$

Apply the lemma to the sum of the tame and principal-unit cocycles, with the chosen subset at each of the eight places. The local models are recovered up to a single torus conjugation at each place. The global correction may ramify elsewhere, but is finite and does not change the Weyl projection. At every other place the latter is cyclic. Every class of (1) there already has one torus conjugator over the entire inverse image. In particular new ramification of the correcting cocycle imposes no extra equation. No assertion of an everywhere unramified extension of the local prescriptions is used.

## 5. Regular algebraic infinity type without changing the tests

For coordinate $i$ the quadratic sign character cuts out an imaginary quadratic field $R_i$ because inversion acts at infinity. The eight characters are distinct. On $R_i$ take a unitary Hecke character unramified at finite places with infinite part
$$
                         (z/|z|)^{12n\,2^i},\qquad n=1,2,\ldots .
$$
It kills units since the possible orders divide 12. Define inverse values on principal ideals and extend to the ideal group by divisibility of the circle. These values can be taken algebraic, since the class group is finite and the prescribed principal values are algebraic. Via Weil reciprocity apply the cocharacter $e_i$ and corestrict from $W_{R_i}$ to $W_{\mathbf Q}$ for the sign action. This is a cocycle since the subgroup fixes that line. In additive notation the formula on coset lifts $s_j$ with $w s_j=s_{wj}h_j$ is $\sum_j s_{wj}\cdot e_i(\psi_i(h_j))$. On the subgroup it is the character divided by its conjugate along $e_i$.

Multiply the sum of these cocycles and the finite global correction into $N$. On $W_{\mathbf C}$ the two sign changes double the angular exponent, giving the type
$$
       (z/\bar z)^{\nu_n},\qquad \nu_n=12n\sum_i 2^i e_i ,
$$
up to the reciprocity inversion. The two integral cocharacters are opposite. No root kills $\nu_n$ by the signed-sum argument of §3. The norm grows strictly with $n$. The Lie algebra of the connected compact closure is $G$-stable and contains the angular derivative. Projecting onto each of the eight distinct signs puts every line in it. Containment in $T$ follows from the finite Weyl quotient, so the connected closure is exactly $T$. In particular all maps are elliptic and have finite centralizer. The construction uses algebraic Hecke characters of infinity type $(k,-k)$ and finite Galois factors. It does not assert an independent automorphic transfer. If companions are used, the standard algebraic Hecke realizations with the same coset formula have the corresponding opposite labeled weights and are potentially crystalline at the coefficient places after removing finite ramification.

At a selected prime all these additions vanish on inertia over $E$ by finite unramifiedness on the quadratic fields. For $i\in I$ the local quadratic extension for that sign is ramified since $i\in A$. The two conjugate unramified characters there agree, so the cocycle is zero on the local sign kernel. On the quotient of order two acting by inversion a cocycle into the circle is a coboundary by divisibility by two. Remove it by axis conjugation. The other coordinates commute with $U_i$. Thus the computation of (4)–(5) survives without a genericity assumption about finite Frobenius angles.

## 6. Realization and the limit of regular kernel tests

At the second prime of every row take $I=B\setminus A$ in the original row notation, so both changes for the reversed order are allowed. At the first prime allow zero, one or two of the changes by using respectively no axis, the first axis, or both axes in the table. If these four choices have sizes $k_j$, (2) and (5) give precisely
$$
                            2^{k_1+k_2+k_3+k_4}
$$
whole-tuple classes among the cyclically trivial classes. For exponent $d$ use $k_j=\min(2,\max(0,d-2(j-1)))$ for $1\le j\le4$. This proves the no-gaps assertion on one field. Different counts correspond to different tuples. The construction does not put different multiplicities on a single fixed tuple.

**Regular-only variant.** An arbitrary list of planes can instead be realized by one prime pair per plane with the same quadratic residue pattern and four additional isolated primes labeled by a basis. Choose the primes successively $1\bmod8$, prescribing the residues or nonresidues at earlier primes by CRT and Dirichlet. Reciprocity makes the pattern symmetric. The isolated primes ensure independence and have cyclic local Weyl group. Take every prime larger than 1000 and use $I=\varnothing$ at all planes. All noncyclic kernels now contain a regular element. The following lists impose the indicated ranks of equations on the eight-dimensional space, as checked in §8. Use $P_b=(1,b)$ and $Q=(6,10)$.
$$
\begin{array}{c|l}
 \text{rank}&\text{planes}\\\hline
 0&\varnothing\\
 2&P_2\\
 4&P_2,P_4\\
 5&P_2,P_4,P_6\\
 6&P_2,P_4,P_8\\
 7&P_2,P_4,P_6,P_8\\
 8&P_2,P_4,P_8,Q
\end{array}
$$
Conversely every rank-two subgroup either contains inversion and imposes nothing, or imposes two equations. Any two distinct planes of the second kind together impose four, by the independent test below. Every higher-rank subgroup contains two such planes, since a three-dimensional subspace contains seven planes and at most three through inversion. Therefore ranks one and three are impossible with only regular kernels. This explains exactly why the two exceptional exponents require a different local mechanism.

**One extra root pair suffices for the gaps.** If the field may vary, use just the row $(1,2)$ for exponent seven, adding the four isolated basis primes. At its first prime take $I=\{5\}$ and at its mate $I=\{6\}$. Both changes have support $\{4,7\}$, so their intersection allows one line. For exponent five add the regular row $(1,4)$, imposing two additional independent equations. Thus no noncyclic kernel in these two constructions needs more than one extra root pair. The second permitted axis in §3 serves to keep a *single field* throughout all nine counts.

## 7. From local conditions to exact pinned counts

Fix the [marked tower and Weil projection](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L528-L606) of XXII and use the constructed compact maps $q$ via that projection, with trivial Deligne factors. For $z$ in (1) put $q^z(w)=z(\gamma w)q(w)$ in multiplicative notation. Coboundaries give global torus conjugations. A simultaneous conjugator of two such aligned maps must centralize the full connected torus, so no further identifications occur. The global symmetry group is $T^G=P$. Indeed invariance under inversion makes $4t$ integral in the frame, and its reduction modulo two must restrict to a codeword on each mask, hence is zero by a nonplane mask and its complement. Positive real parts of complex torus symmetries vanish by absence of invariant directions.

For exhaustion use [XXII, fixed exterior](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L707-L740) conditionally. The compact actions of any competitor are elementwise conjugate, and the Arthur variable is trivial by boundedness as in [the pinned-count proof](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121748-L121808). The joint compact closure is a graph because conjugacy is closed and only the identity is conjugate to the identity. Align on the torus by conjugating a dense generator and using continuity. The aligned maps agree on $T$ and induce the same conjugation there, so the difference is a torus cocycle through $G$. For a lift $h$ of a nontrivial $g$, vary $h$ by $u\in(T^g)^\circ$ so that the closure of powers of $h^2u^2$ contains $(T^g)^\circ$. This avoids countably many proper character equations. The mate of $hu$ has the same square. A compact conjugator therefore centralizes $(T^g)^\circ$. Both $hu$ and the conjugator belong to its connected centralizer, so their commutator in $T$ belongs to the torus generated by coroots orthogonal to $V^g$, contained in $(1-g)T$. Thus the class is cyclically trivial. The local tests above are necessary and sufficient on this finite set. This is the full-torus case of [the alignment argument](https://github.com/jawest/langlands-atg/blob/6e6e0a5b869e439c14c65896642a5a5f6a91dc1c/research/reductive-reciprocity/E8-ABELIAN-FIBRES.md).

For clarity we specify the additional conditional weight argument used from [Four copies, §1](https://github.com/jawest/langlands-atg/blob/6e6e0a5b869e439c14c65896642a5a5f6a91dc1c/research/reductive-reciprocity/E8-FOUR-COPIES.md). Apply [the reciprocal mass, simple ratios and product](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118882-L118978). On each simple ideal with full connected Cartan and elementary abelian sign action on its Cartan space, the ratio is one by induction. Classical types and $G_2$ use [the unit theorem](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L122603-L122614). In exceptional types choose an occurring nontrivial Cartan character. It is quadratic through Weil, by the connected projection kernel, and its full eigenspace lies in the Cartan because the connected action is the full torus. Apply [descent along a character space](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147669-L147691) on the universal lift and [the normalizer-divisor calculation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119294-L119428). The quadratic cases are included in the [auxiliary comparison](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L145445-L145457), [guarded calculation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L146162-L146176), [quadratic exceptional analysis](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L146225-L146249) and [jet comparison](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147076-L147138). The auxiliary prescriptions are not additional local conditions on this final tuple.

In detail, at that tuple the descent gives the sum of the reciprocal strict divisors weighted by the centralizers of the entire character spaces. Each is a proper Levi. On the adjoint diagram every competitor still has the same Cartan action after alignment of the dense torus, because the differences centralize that torus. Finite restriction preserves the connected torus, whose projection to a simple factor of the Levi remains full. The induced Cartan action over its stabilizer is elementary abelian and has no invariant vector, since such a vector would sum by transport to an ambient invariant. Thus lower products are one and the sum is the reciprocal mass, proving the ratio claim. This argument compares sums before taking the ratio. It requires no termwise identification in character descent.

Each symmetry insertion centralizes the Cartan. Its connected centralizer inherits the same full torus and the same argument on simple ideal orbits. Hence [the insertion formula](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L120573-L120604) gives weight one. There is no center or covering divisor for $E_8$. Consequently [the pinned member formula](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121748-L121808) gives
$$
 B_D(y)=2^d/16,\qquad
 m_{\mathrm{disc}}(\pi_*(y))=\sum_{[z]\text{ passing}}\frac1{16}
                          \sum_{s\in T^G}1=2^d .
$$
The counting, local conjugators and arithmetic constructions precede these conditional spectral inputs. The result concerns the pinned tensor with one fixed Whittaker normalization throughout.

## 8. Independent finite verification

This Python 3 script uses direct enumeration of supported representatives, without a binary matrix-rank routine. It checks primality and the complete residue graph, all 65,536 assignments, all 256 coboundaries, the ordered local changes and the sizes of the joint fibers. It also checks every pair among the 28 detecting planes and the seven regular-only examples. The expected printed lines give the two ordered labels followed by the overlap and the two allowed changes. The script proves finite identities only.

~~~python
from itertools import combinations, product
from math import isqrt

P = (1009,1097,1033,1297,1129,3793,1489,5081)
pairs = [(1,2),(1,4),(1,8),(6,10)]
labels = sum(([a,b] for a,b in pairs),[])
for j,p in enumerate(P):
    assert p%8 == 1 and all(p%k for k in range(2,isqrt(p)+1))
    for i,q in enumerate(P):
        if i!=j:
            assert pow(q,(p-1)//2,p)==(p-1 if i//2==j//2 else 1)
for d in range(1,16):
    assert any((d&x).bit_count()%2 for x in labels)

def total(seq):
    x=0
    for y in seq: x ^= y
    return x
def sub(m):
    return [i for i in range(8) if m>>i&1]
def syn(m):
    return total(2*i+1 for i in sub(m))
B=(177,210,116,232)
M=[total(B[j] for j in sub(g)) for g in range(16)]
assert M[15]==255
rep={g:{syn(v):v for v in range(256) if v&M[g]==v} for g in range(1,15)}
assert all(len(r)==16 for r in rep.values())

# Direct table of group homomorphisms and of torus coboundaries.
H=[tuple(total(x[j] for j in sub(g)) for g in range(16))
   for x in product(range(16),repeat=4)]
D={tuple(syn(t&m) for m in M) for t in range(256)}
assert len(D)==256
def obstruction(a,b,f):
    return (rep[a][f[a]] ^ rep[b][f[b]]) & M[a] & M[b]
def hidden(a,b):
    return [rep[b][2*i+1]&M[a] for i in sub(M[a]&~M[b])]
for a,b in pairs:
    for u,v in [(a,b),(b,a)]:
        r,s=hidden(u,v)
        assert r and s and r!=s
        assert all(obstruction(u,v,f)==0 for f in D)
        print((u,v),sub(M[u]&M[v]),sub(r),sub(s))
        # The relation uses the unique glue completion off the inertia mask.
        for i in sub(M[u]&~M[v]):
            h,=[w for w in range(256) if syn(w)==0 and w&M[u]==1<<i]
            assert h.bit_count()==4

# Count actual joint restriction values before quotienting.
hist={}
small={}
for f in H:
    key=tuple(obstruction(a,b,f) for a,b in pairs)
    small[key]=f
    hist[key]=hist.get(key,0)+1
assert len(hist)==256 and set(hist.values())=={256}
for bset,rank in [((),0),((2,),2),((2,4),4),((2,4,6),5),
                  ((2,4,8),6),((2,4,6,8),7),((2,4,8,10),8)]:
    tests=[(1,b) if b!=10 else (6,10) for b in bset]
    assert sum(all(obstruction(a,b,f)==0 for a,b in tests)
               for f in small.values()) == 2**(8-rank)
for d in range(9):
    spaces=[]
    for j,(a,b) in enumerate(pairs):
        r,s=hidden(a,b)
        spaces.append(({0},{0,r},{0,r,s,r^s})[min(2,max(0,d-2*j))])
    assert sum(hist[k] for k in product(*spaces))==256*2**d

# Two distinct detecting planes impose four conditions together.
planes=sorted({tuple(sorted((a,b,a^b))) for a,b in combinations(range(1,15),2)
               if a^b!=15})
assert len(planes)==28
for (a,b,_),(c,d,_) in combinations(planes,2):
    assert sum(obstruction(a,b,f)==obstruction(c,d,f)==0 for f in small.values())==16
~~~

