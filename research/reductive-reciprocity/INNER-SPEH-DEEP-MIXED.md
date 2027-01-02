# A depth change for two seed conditions in dimension eight

**Conditional proof for review.** Keep the signed seed $R$ of [§9](jl-monodromy/jl-monodromy.pdf), normalized on wild inertia at two. Work at $k=4$ only, over a common finite coefficient extension of $\mathbf Q_3(j)$, $j^2=-1$. The comparison sets are inverse images of unions of conjugacy classes in a finite **seed and cyclotomic** quotient. No condition is imposed on the extension entries. Write $G=G_{\mathbf Q,S}$ and $P=\ker(R,\varepsilon)$.

The [mixed example modulo nine](INNER-SPEH-MIXED-NINE.md) shows that one cannot generally compare just a negative cyclotomic sign and a positive unipotent class whose first derivative is nonzero. Here we ask what happens when the unipotent is already identity modulo nine.

**Hypothesis.** Take any two allowed four-slot realizations $V,V'$ as in the [parity criterion](jl-parity-criterion/jl-parity-criterion.pdf). Suppose their good Frobenius matrices are integrally conjugate on fixed stable lattices on a relative-density-one subset of a comparison set as above. The set must include the reductions of both
$$
                  (I,-1),\qquad (I+N,1),
       \qquad N^2=0,\quad N\ne0,\quad N\equiv0\pmod9
$$
in the actual seed image. Either seed sign can be reversed by the wild central sign. The second condition requires an **actual lift** of cyclotomic value one, not just vanishing of a discriminant modulo the cutoff.

**Conclusion.** Elementwise integral conjugacy holds on the **original fixed lattices** for every group element. Sections 1–3 first prove the following weaker assertion; §4 recovers the lattices. Either $V\simeq V'$ in characteristic zero, or the two are the short middle-arrow shears of a common parity action with proportional Kummer norms. In particular the pair are integral companions, and there exist stable lattices giving simultaneous comparison on every decomposition group. This intermediate conclusion alone would not give the original-lattice assertion.

Write $W=\mathrm{Ad}^0 R$ and $E$ for the common coefficient field. Use the arithmetic inputs of the parity criterion, the [signed rational form, §1](INNER-SPEH-THREE-FIELDS.md), the [two special derivatives](INNER-SPEH-RELATIVE-RANK.md), and $H^2(G,W(3))=0$ for $W=\mathrm{Ad}^0R$ from §9 of the main paper. Thus $H^1(G,W(3))$ has dimension one by Euler characteristic: there are no global invariants and the minus space at infinity has dimension one. The scalar weight-three group also has dimension one. By [finite Chebotarev and compactness](INNER-SPEH-DETECTING-PROGRESSIONS.md), comparison holds at every group element over the specified classes.

## 1. Lift the seed with both corrections zero

Work in the compact joint image of $(R,\varepsilon,V,V')$. Temporarily rescale the slots so the positive entries of both actions are in the maximal ideal. This describes the group topology, not a new pair of lattices for comparison. The kernel $K$ of the residual seed and cyclotomic projection is pro-three. Its quotient is the dihedral group $\Delta$ of order eight times the cyclotomic sign: the residual field does not contain $\sqrt{-3}$.

Choose a complement $Q=\Delta\times\langle d\rangle$ with the actual wild image as dihedral part. Here and below use Schur–Zassenhaus in finite quotients, then compactness for the pro-three kernel. In the preimage of the dihedral factor the two complements are conjugate under the kernel, so the prescribed wild subgroup can be retained. We will also use that for a prime-to-three finite group $A$ acting on a pro-three group $B$, fixed cosets modulo a closed invariant normal subgroup $B_0$ have fixed representatives: for a fixed coset $xB_0$ the complements $A,x^{-1}Ax$ in $B_0\rtimes A$ are conjugate under $B_0$.

Average the two filtered splittings over $Q$. Its action is now graded, with $R(d)=I$ (an involution congruent to identity), $\varepsilon(d)=-1$, and $d$ acting by the parity sign. The cyclotomic image of $K$ is $1+3\mathbf Z_3$ by the prime-to-three index. Lift $4$ to a $Q$-fixed element $s$ in $K$. Commutation with the wild plane makes its blocks scalar and commutation with $d$ kills odd distances. Diagonalize $s$ by triangular changes commuting with $Q$, possible because its four graded scalars are distinct. From now on keep these splittings and transport the original lattices along them.

Put $K^1=K\cap\ker\varepsilon$. With $r_0,S_0$ rotation and reflection, $H=r_0S_0$ and $\sigma(j)=-j$, the signed descent $R=\chi_{-2} H R^\sigma H^{-1}$ implies
$$
 R(K^1)\subseteq\mathcal S_1,\qquad
 \mathcal S_a=\{M\equiv I\bmod3^a:\det M=1,\ H M^\sigma H^{-1}=M\}.
$$
Indeed the twisting quadratic character is trivial there, as is the determinant. The trace-free lattice of this rational form has basis $H,jr_0,jS_0$ over $\mathbf Z_3$. The first derivative $(R-I)/3\bmod3$ maps $K^1$ onto its three-dimensional prime-field reduction: the wild conjugates of the two tame derivatives $jS_0-H$ and $-j(S_0+r_0)$ supply all three lines by character projections.

For each axis choose a noncentral $\delta_i\in\Delta$ spanning the same centralizer. The derivative vector is fixed by $\langle d,\delta_i\rangle$, so fixed-point lifting gives an actual $g_i\in K^1$ centralizing both. Put $M_i=R(g_i)$. The parity sign kills the odd distances, leaving only the square-zero distance-two matrix $X_i$ in the first action and $X'_i$ in the second. Each block commutes with $M_i$ because both centralize $\delta_i$, whose centralizer algebra is commutative. Write a hat for four repeated diagonal copies. Then
$$
 V(g_i^3)=(I+3X_i)\widehat{M_i^3},\qquad
 V([s,g_i])=I+15 X_i
$$
and likewise with primes, using $[s,g]=sgs^{-1}g^{-1}$. The commutator has trivial seed and cyclotomic image. Thus
$$
                       g_i^3[s,g_i]^{-1/5}
$$
has zero correction on **both** sides. The power is legitimate in the compact pro-three cyclic closure: $-1/5\in\mathbf Z_3$.

These three pure lifts have seed images $I+9D_i\bmod27$ for a basis $D_i$ of the rational trace-free reduction. Cubing raises the depth by one while preserving the leading coefficient. Every layer of $\mathcal S_a$ embeds by its first digit into this same additive three-space, by the determinant and descent identities. Successive approximation by products of the pure lifts and their powers, then closedness, therefore provide pure lifts of **all** of $\mathcal S_2$. No logarithmic dimension count alone would prove this integral assertion.

In particular there is a $w$ with $\varepsilon(w)=1$ and
$$
          V(w)=V'(w)=\widehat{I+N}.
$$
Indeed the given actual seed lift lies in $\mathcal S_2$. All seed conjugates of $I+N$ have pure lifts by the same argument, not by presuming conjugation in the filtered representations preserves purity.

## 2. Which equations survive a fixed unipotent?

Use the notation of §§2–4 of the parity criterion: $P_i$ is the joint kernel through distance $i$ on $P$, and $F_{i,a}$ the leading entry at distance $a$ on $P_{a-1}$. For arbitrary $p\in P,v\in P_1,h\in P_2$, compare
$$
                  h\,v^{3^n}p^{3^{2n}}w s^{3^m}.
$$
For large $m$ this lies over the positive class. Its distinct graded eigenvalues force lower triangular intertwiners with diagonal blocks centralizing $N$. For each fixed $n$, let $m\to\infty$ first along a convergent subsequence. Every limit below is in the same compact space of isomorphisms between the two transported lattices, so inverse bounds are uniform. At $j-i=a$ the equation has the form
$$
 D_j A_{ji}M-A'_{ji}M D_i+[Q_{ji},M]
 +\sum_{i<l<j}(Q_{jl}A_{li}M-A'_{jl}M Q_{li})=0,
$$
where $M=I+N$ and $A,A'$ are the positive parts before multiplication by $\widehat M$. The commutator need **not** vanish. Apply trace and trace against $N$ first, killing it exactly. Now divide by $3^{2n},3^n,1$ at distances one, two, three respectively. Shorter terms tend to zero by the binomial expansion of Lemma 3 of the parity criterion. A single subsequence gives bounded invertible limiting blocks $D_i=u_i(I+v_iN)$. With $F,F'$ the corresponding leading values at $p,v,h$, we get simultaneously
$$
 \mathrm{tr}(NF')=(u_j/u_i)\mathrm{tr}(NF),\qquad
 \mathrm{tr}(F'MD_i)=\mathrm{tr}(D_jFM).
$$
These projected equations alone do not give a determinant relation.

For that relation use the negative fibre. Compare $vd\tau_T^{3^m}s^{3^m}$, with $\tau_T$ a conjugate of special unipotent inertia. The diagonal intertwiners centralize its nilpotent $T$. At the limit the distance-one terms are zero, and the endpoints of a distance-two block have the same parity sign. Hence we get the full relation
$$
              F'_{i,2}(v)=D_{i+2}F_{i,2}(v)D_i^{-1}
$$
with $D_i$ in the centralizer of $T$. This second test need not use the same intertwiners as the first.

## 3. Recovering the parity alternatives

Here are the changes needed to apply the parity proof, rather than invoking the original simultaneous matrix lemma on a fibre where it does not hold.

1. Varying the pure lift through seed conjugates makes the $N$-pairings separate trace-free parts. Their span is the full trace-free plane algebra by adjoint irreducibility. A scalar input therefore gives scalar output, and ordinary trace gives its ratio. This detects the same active steps and higher edges on both sides.
2. For each fixed conjugate nilpotent, hold generic higher readings fixed while varying $p$, as in §3 of the parity criterion. Their pairings or scalar readings fix the higher ratios independently of $p$. Thus the label equations there hold. The consecutive-step commutator is scalar; the extreme commutator in a three-step window is detected by the higher-edge test. Hence the same propagation lemma applies.
3. The negative fibre gives projective constancy on the trace-free parts of the distance-two maps by the determinant calculation of §2 of that paper. One generic simultaneous positive test realizes those constants with the normalized adjacent ratios, so a **single** slot rescaling aligns the calibrating edges. No new triangular basis change is needed. With ratio one on an edge, varying $N$ recovers its trace-free part; summing eight wild conjugates of the input gives simultaneous scalar readings and recovers the scalar part. The latter step is necessary because the ordinary trace equation at a nonscalar value contains the unknown $v_i$. Generic tuples specialize by boundedness, as in the original argument.
4. If all adjacent steps split, the top entries are genuine cocycles. A surviving trace-free top class has a constant projective multiplier by the dimension-one input for $W(3)$; if only the scalar survives, use the scalar version. This fixes the relative parity scaling. The projected equations then recover both components as in step 3. A vanishing leading restriction descends to zero in our $s$-normalized splittings.

Consequently §4 of the parity criterion gives actual equality in the normalized coordinates, or the common short middle shear. In the latter case erase the even corrections on $P$ by the cancellation in §5 of that paper. Multiply the resulting pure shear by $w$. If $\mathcal N=\widehat N$ and $J$ is the short shift, then
$$
 \big((I+zc(p)J)(I+\mathcal N)-I\big)^2=2zc(p)J\mathcal N .
$$
Here $z$ is the same nonzero cancellation factor on both sides and $J\mathcal N\ne0$. Integral comparison preserves the respective operator norms. Cancelling the common constants gives $|c'(p)|=\lambda |c(p)|$ on $P$. This proves the asserted global alternatives.

## 4. Keeping the original lattices

The argument so far could have lost the original lattices. In the normalized coordinates they need not be sums of four separate slot lattices: slots zero and two, or one and three, can mix. The following additional argument recovers **elementwise integral conjugacy on the original lattices**.

### A determinant-preserving average

Transport the two given lattices under all basis changes in §§1–3. Suppose a limiting lattice isomorphism $Q_*$ is lower triangular with every block in $\mathcal C=E[I,N]$ and with zero scalar part at both distance-two positions. Write $q_{ji}$ for scalar parts under the homomorphism $uI+vN\mapsto u$ and $u_i=q_{ii}$. Average $Q_*$ by the common complement on source and target. This gives a map of lattices, since the group order is a unit. The sign kills odd distances, and wild averaging takes each remaining block to its half-trace times identity. Thus the average is $\mathrm{diag}(u_iI)$. Its determinant is exactly that of $Q_*$, since $\det(uI+vN)=u^2$. Equivalently, composing the average with the inverse of the original isomorphism gives an integral endomorphism of determinant one, hence an automorphism. We will ensure its diagonal ratios are the ones required for comparison.

### Producing commuting tests

All the following tests are constructed in the actual compact joint image and project trivially to the seed and cyclotomic coordinates. Thus products of these tests preserve the prescribed fibre. We never need independent variation of arbitrary correction entries.

* For $p\in P$ put $g=pdp^{-1}d^{-1}$. Since $dgd^{-1}=g^{-1}$, its finite unipotent logarithm has only odd distances: $2F_1(p)+C_3$ and likewise on the other side. Distances one and three commute in four slots. Conjugation by $s$ scales them by $4,64$, so $g^{64}(sgs^{-1})^{-1}$ has logarithm exactly $120F_1(p)$ and similarly with primes. Taking powers in $\mathbf Z_3$ gives paired pure first tests with exponent anywhere in $120\mathbf Z_3$.
* For $v\in P_1$, $v(dvd^{-1})$ has just the doubled distance-two reading, since the third cancels and all products vanish. The two distance-two readings now agree. An element of $P_2$ is itself a pure top test.
* For a pure second or third test $a$, the element $(waw^{-1})(w^{-1}aw)a^{-2}$ replaces every block $Y$ by
$$
             (I+N)Y(I-N)+(I-N)Y(I+N)-2Y
               =-2NYN=-2\mathrm{tr}(NY)N .
$$
The last identity follows in a matrix-unit basis for $N$. A nonzero trace-free leading map has a nonzero $N$-pairing on some argument by equivariance and the spanning of the conjugates. An integer combination avoids all finitely many required kernels. Thus we get a common pure second test $I+W_2$ with blocks $xN,yN$, nonzero wherever the trace-free map survives. For a nonzero top map use the same operation if its trace-free component survives, and otherwise use a nonzero scalar reading.

Multiply these tests by $w s^{3^m}$, taking $m$ large so the seed condition holds. All blocks commute with $N$. A lattice intertwiner is lower triangular by spectral separation. All its blocks commute with $N$ as well: the diagonal blocks do, and each subsequent Sylvester equation has a unique solution by disjoint spectra. Conjugating the solution by $I+N$ preserves its equation by induction. Thus all blocks belong to $\mathcal C$ and we can use the scalar quotient **before** taking limits. As $m$ tends to infinity the common repeated $I+N$ cancels because every intertwiner block commutes with it.

### When a step is split

At each special place the fourth-power equation is $4a_0a_1a_2+2a_2b_0+2a_0b_1=0$ with $b_i-a_i a_{i+1}\ne0$. Thus $a_0=0$ forces $a_2=0$ and conversely. The two places determine the scalar Kummer classes, so the outer steps vanish together globally. The possible non-full supports are the two outer steps, the middle step, or none. Both distance-two trace-free maps are nonzero. Take the common $W_2$ test with $x,y\ne0$ as above. Include an arbitrarily small degree-one test of the existing support when needed. With no adjacent steps, include a common homogeneous top test if a top arrow is present, using a nonzero scalar or $N$-multiple as appropriate.

At each inactive adjacent position the intertwiner block vanishes at every finite stage: the homogeneous Sylvester equation has only the zero solution. Thus every intermediate term in the distance-two equation is zero, because at least one of its two steps is inactive. In the scalar quotient the distance-two action terms vanish as well: $W_2$ has blocks in $EN$ and the first shift squares to zero. The homogeneous equation now gives $q_{20}=q_{31}=0$ exactly.

Let $m\to\infty$ with the tests fixed. The repeated unipotent cancels, and the distance-two equations yield $x(u_2-u_0)=y(u_3-u_1)=0$. Thus $u_0=u_2$ and $u_1=u_3$. A nonzero first test forces the prescribed ratio between the parities. If no adjacent step is active, all adjacent intertwiner blocks vanish, so the top equation has no intermediate terms either. A nonzero common top test forces $u_0=u_3$. With no top bridge, independent parity scalings commute with the action.

The average now gives the required lattice isomorphism. For equal actions the diagonal scaling commutes with every group element. In the middle-shear case choose the degree-one argument separately for each desired ratio $c'(g)/c(g)$. This is possible even outside $P$: choose a common preimage $\tilde s$ in $G$. In the normalized representatives the two forms are evaluated on the same rational vector $X(g)-(1-\varepsilon(g))X(\tilde s)/(1-4)$ with $X=(\kappa_5,\kappa_{17})$. Multiply by a common power of three to realize that pair on $P$, then use the homogeneous projection and small scaling. At common zeros any attained parity ratio works. The resulting parity scaling intertwines the chosen matrices, not necessarily the whole group at once.

### Full chains

The actions agree after §3. Normalize the common adjacent readings at a generic argument to one. The corresponding homogeneous first matrix is the scalar shift $J_1$. At least one trace-free distance-two reading survives: otherwise weight descent kills both local second readings, contradicting the fourth-power test in the parity proof. Choose $W_2$ as above with $(x,y)\ne(0,0)$.

Fix $t\in\mathbf Q_3^\times$. With $e=\varepsilon(s^{3^m})$, use the joint element
$$
              \exp(W_2)\exp((1-e)tJ_1)\, w s^{3^m}.
$$
For each fixed $t$ it exists for sufficiently large $m$. In the scalar quotient its action, up to a common scalar, is the conjugate of $\mathrm{diag}(1,e,e^2,e^3)$ by $\exp(tJ_1)$. The scalar quotient of any intertwiner is therefore
$$
                 \exp(tJ_1)\,\mathrm{diag}(u_i)\exp(-tJ_1).
$$
In particular
$$
 \begin{aligned}
 q_{i+1,i}&=t(u_i-u_{i+1}),\\
 q_{i+2,i}&=t^2(u_i-2u_{i+1}+u_{i+2})/2,\\
 q_{30}&=t^3(u_0-3u_1+3u_2-u_3)/6 .
 \end{aligned}
$$
First pass to a limit in $m$. The intertwiner now commutes with $W_2$, giving
$$
 x(u_0-u_2)=y(u_1-u_3)=0,\qquad x q_{32}=y q_{10}.
$$
If only $x\ne0$ then $u_0=u_2=u_3$; if only $y\ne0$ then $u_0=u_1=u_3$; if both are nonzero then $u_0=u_2$ and $u_1=u_3$. In each case the cubic difference is the remaining difference times a nonzero constant (up to sign $3,3,4$ respectively). Lattice isomorphisms and inverses are bounded **independently of $t$**. Sending $|t|_3$ to infinity now forces every diagonal difference to be $O(|t|_3^{-3})$, so the distance-two scalar parts tend to zero. A subsequential limit has all diagonal scalar parts equal. Its determinant-preserving average is the required scalar lattice isomorphism.

This proves the original-lattice assertion. It does not assert one integral conjugator for a whole decomposition group on those particular lattices. Nor does it apply to general length: in §1 cubing cancelled a square-zero even correction, and the last calculation used four slots.

## 5. Checking the lift hypothesis in a finite quotient

Use the standard joint reduction modulo $3^m$ here, or its full inverse image. For a coarser quotient one must ask whether there is a suitable representative above the given class. After removing a central sign, let the seed component be $I+3^a C\bmod3^m$ with $2\le a<m$ and $\bar C\ne0$, with trivial cyclotomic coordinate. The seed is in the rational form of §1, since the twisting character is trivial on the residual seed kernel. The lift test is
$$
     \mathrm{tr}(C)=\det(C)=0\pmod{3^{m-a}}.
$$
This is a test on the **divided** difference. Necessity follows from square-zero nilpotence. Conversely remove the scalar part of $C$, without changing it to the specified precision. Write the trace-free part as $xjS_0+yH+zjr_0$ in the rational integral basis. Its square is $(-x^2+y^2+z^2)I$. A nonzero residual solution is smooth, since one partial derivative is a unit. Hensel lifting gives an exact square-zero matrix in the required class, realized by the pure lift lemma with cyclotomic character exactly one.

In particular, modulo 27 a nonzero nilpotent second digit suffices. The classes of $(I,-1)$ and $(I+9T_5,1)$ modulo 27 therefore suffice in dimension eight, while the corresponding first-digit pair $(I,-1)$ and $(I+3T_5,1)$ modulo nine fails. These are **different tests**: the second-digit positive class reduces to the identity, not to the first-digit unipotent. This is not a claim that adding digits to the same non-detecting fibre makes it detecting.

This is a conditional paper argument. The finite-dimensional algebra and the construction of the joint arithmetic image should be distinguished in any formalization.
