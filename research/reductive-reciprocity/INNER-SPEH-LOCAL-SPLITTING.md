# Is the everywhere locally split extension unique?

**Draft for scrutiny.** A complement to [Realizing monodromy after Jacquet–Langlands transfer, §10](jl-monodromy/jl-monodromy.pdf#page=17). There is a sharp answer in length four, a reduction in all lengths to one test in length six if that test is nonzero, and a relation between the two extension directions. No nonvanishing of the test is asserted.

## Two directions, one sequence

Take the compatible even tower of Proposition 13 of the paper, with a single choice of the even matrix cocycle $F$ throughout. Write $U_m$ for the even slots of the realization of length $2m$. Thus $U_m$ has dimension $2m$, with constituents $R_0(2j)$ for $0\le j<m$; the odd slots are $U_m(1)$. Use $U_1=R_0$. Fix any finite coefficient field $E$ as in that construction.

For $G=G_{\mathbf Q,S}$ with $S=\{2,3,5,17,\infty\}$, put
$$
 D(X,Y)=\ker\left(H^1(G,\mathrm{Hom}(X,Y))
             \longrightarrow\prod_v H^1(\mathbf Q_v,\mathrm{Hom}(X,Y))\right).
$$
The quotient in an extension is $X$ and the subobject is $Y$. We require an actual splitting at every place, without chosen splittings. We are counting extension classes, not arbitrary representations with matching semisimplifications.

**Proposition.** There are subspaces $C_n\subseteq E^n$, for $n\ge1$, containing the constant vectors, such that for every $m\ge2$
$$
 \begin{aligned}
 D(U_m(1),U_m)&\simeq C_{m-1},\\
 D(U_m,U_m(1))&\simeq C_m\cap\{s:\textstyle\sum_j s_j=0\}.
 \end{aligned}
$$
Deleting either endpoint sends $C_{n+1}$ to $C_n$. In particular the first space has dimension between $1$ and $m-1$, and the second has dimension $\dim C_m-1$. Reversing the arrow therefore loses exactly one dimension **relative to the next length**, not necessarily at the same length.

At $k=4$ the first space is exactly the line of Theorem 20. In particular there is only one nonsplit middle term in that direction up to isomorphism, for these fixed blocks. If $C_2$ is a line, then every $C_n$ is the constant line by the consecutive-pair test. In that case the first space always has dimension one and the reverse space always vanishes.

## Why degree one detects the class

Number both blocks by their actual seed twists. In the coefficient module filter maps by the difference $r$ of target minus source twist, keeping distances at least $r$. Even corrections in $F$ increase the distance by multiples of two, so this is a filtration by $G$-modules. Distances are odd and the individual graded entries are
$$
 B_r=(E\oplus W)(r),\qquad W=\mathrm{Ad}^0 R_0.
$$
No such entry has global invariants. At three there are no invariants either: for $W(r)$ the residual module is $\bar W(1)$, with no local invariants by §3, and for the scalar use $r\ne0$. At two the adjoint assertion follows from wild irreducibility; at the special primes $5,17$ the monodromy line shows that invariants are possible only in $W(-1)$.

Here are the two injection facts we need.

* For **every odd** $r$, localization at three is injective on $H^1(G,W(r))$. Indeed §3 proves this by reduction for negative odd twists and the identical proof works for positive ones: the residual module and both invariant tests are unchanged.
* For odd $r\ne1$, joint localization at the four finite places of $S$ is injective on $H^1(G,E(r))$, by the same lattice argument: the residual character is cyclotomic modulo three and nontrivial at all four places, and the four Kummer classes of $2,3,5,17$ are detected by valuations. At $2,5,17$ the rational local $H^1$ here vanishes by duality and Euler characteristic, so localization at three alone is injective as well.

Consequently a locally split class can be represented in strictly positive distances. Indeed project successively to the lowest distance: its class is zero there by injection at three, and a lift to the next filtered piece is unique in cohomology since there are no global invariants in the discarded piece. The lift stays locally zero at three since there are no such local invariants there either. The same holds at two. At $5,17$ do **not** make that inference across distance $-1$.

In distance one the adjoint class vanishes by the first injection. The scalar class is zero at two and three. By Kummer theory it is thus a multiple of
$$
      c_*=M\kappa_5-L\kappa_{17},\qquad L=\log_3 5,\quad M=\log_3 17:
$$
the valuations at two and three are zero and the remaining logarithmic coordinate must vanish. Both special valuations of $c_*$ are nonzero. If every such multiple vanishes, the same argument in each higher odd distance kills the entire class. This proves the desired detection.

## The common positive coefficient module

Let $P_n$ be the positive part of $\mathrm{Hom}(U_n,U_n(1))$. In indices $0,\ldots,n-1$ its matrices have target index at least source index. The positive part of $\mathrm{Hom}(U_m(1),U_m)$ is $P_{m-1}$: omit the last source and the first target, then untwist both by one. Indeed the last source is killed and the image lies in the tail of the target. The identifications of the truncation and tail with shorter blocks follow from the same polynomial action in each slot.

Define $C_n$ by taking classes in $H^1(G,P_n)$ zero at two and three and reading off their $n$ multiples of $c_*$ in distance one. The preceding argument gives injectivity. The constant vector is realized by $c_*$ times the identity matrix between the two underlying copies: that matrix transforms by the cyclotomic character. Deleting first or last index means restricting to corresponding tails or passing to corresponding quotients, so the endpoint maps preserve the condition. The maps from positive to full coefficient modules induce injections on global $H^1$ by vanishing of invariants of the negative quotients.

It remains to test splitting in the full modules at the special primes. Locally put both blocks in the models of §10. At $q=5,17$, any positive class is determined by its distance-one entries, since $H^1(\mathbf Q_q,B_r)=0$ for $r\ge3$ by local duality and the invariant tests. The local basis changes into these models have identity on the graded pieces. Write $u_j,v_j$ for their Jordan chains of length $2m$ starting in degrees zero and one. A distance-one entry $s_i c_*$ gives the same tame scalar $a_i=s_i\,\mathrm{ord}_q(c_*)$ on the two seed vectors. The models below have diagonal Frobenius and inertia given by exponentiating the logarithm: the added arrows raise Frobenius degree by one and give exactly these scalar extensions on adjacent slots. Thus they represent the prescribed positive classes.

* From odd slots to even, add $v_j\mapsto a_{\lfloor j/2\rfloor}u_{j+2}$ to the logarithm when $j+2<2m$. There is always a complementary chain $v_j+b_j u_{j+1}$: start at $b_0=0$ and take $b_{j+1}=b_j+a_{\lfloor j/2\rfloor}$ while the extra term exists. There is no endpoint constraint.
* From even slots to odd, add $u_j\mapsto a_{\lfloor j/2\rfloor}v_j$. A complementary chain $u_j+b_j v_{j-1}$ now requires $b_0=b_{2m}=0$ and the same recurrence. This is possible precisely when $2\sum_i a_i=0$. Necessity also follows from the $2m$-th power of the logarithm on $u_0$, which is $(2\sum_i a_i)v_{2m-1}$, zero on the split sum.

Both graph changes respect Frobenius. Away from $S$ the extension is unramified and splits by disjoint Frobenius spectra of the two parities (purity of the seed). At infinity use averaging. This proves the proposition. As a small check, iterating the two matrices on the first quotient vector for $2\le m\le7$ and all lists of $a_i$ in $\{-2,-1,0,1,2\}$ gives the displayed endpoint coefficients in all 117,180 cases. This check concerns only the chain calculation.

## The first test is a relative cup

Choose a Kummer representative of $c_*$ which vanishes as a cocycle at three, possible by subtracting a global coboundary. Write $y=F_1$ for the first trace-zero correction, with values in $W(2)$ and local coordinates $(1,1)$ in the parity construction. In $P_2$ the first two scalar entries $s_0 c_*,s_1 c_*$ give a single further entry of distance three. The action on a diagonal matrix with scalars $a,b$ adds $(a-b)y(g)$ off the diagonal, with the additional cyclotomic twist on the input. Hence its remaining cocycle equation in the adjoint component is
$$
                 dz=-(s_0-s_1)y\smile c_* ,
      \qquad z\in C^1(G,W(3)),
$$
using $dz(g,h)=g z(h)-z(gh)+z(g)$. The scalar component can be zero. There is no higher entry. At three the primitive must be a coboundary: indeed the projected cocycles there vanish and neither distance-one copy has invariants. At two the scalar Kummer inputs are locally coboundaries and $H^1(\mathbf Q_2,B_3)=0$.

Thus $C_2=E^2$ **if and only if** $y\smile c_*$ admits a global primitive whose restriction to three is a coboundary. Otherwise $C_2$ is exactly the constant line. For the signed seed §9 gives $H^2(G,W(3))=0$, so take any primitive and test its restriction in
$$
 H^1(\mathbf Q_3,W(3))/\mathrm{res}_3 H^1(G,W(3)).
$$
The class in this quotient is independent of the primitive. This is a two-dimensional target: local dimension three by duality and weights, global dimension one by global Euler characteristic and the signed vanishing, with injective restriction. In particular **ordinary cup vanishing is insufficient to conclude that the test passes**. What matters is whether the primitive can be made locally trivial.

This last class is linear in $y$. A nonzero value even once forces the constant-line answer at every length for that compatible tower. A zero value gives a second independent everywhere locally split class in length six in the first direction and one in length four in the reverse direction; it does not by itself decide all higher lengths.

## Growth law and the two types of pairing

There is a constraint on the whole sequence, even without evaluating the first test. Write $C_n^+$ and $C_n^-$ for the spaces of palindromic and antipalindromic vectors in $C_n$ respectively. Put $C_0=0$.

**Claim.** Reversal preserves $C_n$, and
$$
                 \dim C_n^+ = 1+\dim C_{n-1}^- \qquad(n\ge1).
$$
Either $C_n=E^n$ for every $n$, or $\dim C_n$ is eventually constant. If the first proper subspace occurs at $n=r$, the dimensions are at most $r-1$ thereafter. In particular if the first relative cup vanishes, $C_3$ contains **every** vector $(a,b,a)$, even before any higher cup is examined.

Here is the reason the symmetry matters. Put $z=x^2$. On $U_n$ take the coefficient of $z^{n-1}$ in the determinant pairing of two polynomial vectors. This is perfect alternating with multiplier $\det(R_0)\varepsilon^{2n-2}$ since the correction has determinant one. On $P_n\subset\mathrm{End}(U_n)(1)$ the resulting adjoint is equivariant, preserves the distance filtration, and reflects matrix entries about the antidiagonal, taking the symplectic adjoint on the seed. In distance one it reverses the scalar list. On the single farthest entry it is $+1$ on scalars and $-1$ on trace-zero matrices. This proves reversal invariance.

For $n\ge2$, let $M_n$ be the lists for which both length-$(n-1)$ windows belong to $C_{n-1}$. Then
$$
                         C_n^+=M_n^+ .
$$
Indeed quotient $P_n$ by its farthest entry $B_{2n-1}$. The result is the fibre product of the two window modules over their overlap, using the zero module for an empty overlap. Window classes agree on the overlap by injectivity of the list coordinates. The exact sequence for this fibre product gives a unique glued class since the overlap has no global invariants. Its restrictions at two and three vanish for the same reason with local invariants. A palindromic list therefore gives an adjoint-fixed class.

It remains to lift just this fixed part. Taking fixed parts is exact in characteristic zero. Its omitted entry is **only** $E(d)$ with $d=2n-1\ge3$. We have $H^2(G,E(d))=0$ by [the scalar calculation, §1](INNER-SPEH-TWO-COORDINATES.md); restriction on $H^1$ at three is an isomorphism by the injection above and the two Euler characteristics (both dimensions one). Hence there is a global lift and we may cancel its restriction at three: that restriction comes from the omitted entry by exactness. At two the corresponding local $H^1$ is zero. This proves the equality. At no point is a higher trace-zero obstruction assumed to vanish.

For the dimension assertions take $R=E[X,Y]$ and identify the dual of a length-$n$ list space with $R_{n-1}$ by reading coefficients in the order $X^{n-1-j}Y^j$. Put $I_{n-1}=C_n^\perp$. The endpoint maps make $I$ a homogeneous ideal. Multiplying the preceding relations by $X,Y$ gives exactly $M_n^\perp$, so the equality for palindromes shows that all **new** generators can be taken antisymmetric. Each is $X-Y$ times a symmetric polynomial. Thus
$$
 I=(X-Y)JR,\qquad J\subset A=E[X+Y,XY],
$$
for a homogeneous ideal $J$ of the symmetric ring. With $h_j=\dim(A/J)_j$ in the grading of weights one and two, and $h_j=0$ for negative indices, $R=A\oplus(X-Y)A$ gives
$$
                  \dim C_n^-=h_{n-2},\qquad
                  \dim C_n^+=1+h_{n-3}.
$$
For the second formula use $A/(X-Y)^2 A\simeq E[X+Y]$. This gives the stated identity. A first nonzero relation in degree $r-1$ and its multiples already give the bound $r-1$. More precisely if $I\ne0$, let $g$ be the homogeneous greatest common divisor of its generators. After division by $g$ the remaining forms have no common projective zero over an algebraic closure, hence generate all sufficiently high degrees. Consequently $\dim C_n=\deg g$ for large $n$.

**Meaning for extensions.** Use the cross pairing of the two blocks $U_m,U_m(1)$, with multiplier $\det(R_0)\varepsilon^{2m-1}$. For either direction, a palindromic class admits a perfect symmetric form and an antipalindromic class a perfect alternating one. In fact use an adjoint eigen-cocycle by averaging. For the alternating seed-block pairing $B$ above and the subobject written first, take the form
$$
       B(u,v')\ \pm\ B(v,u')
          \quad\text{on }(u,v),(u',v').
$$
The minus sign makes this symmetric and is preserved by shears with self-adjoint entry; the plus sign makes it alternating and requires skew-adjoint entry. In the odd-to-even direction deleting the unused end slots still pairs the remaining entries in reversed order. In the even-to-odd direction the extra trace constraint removes one symmetric direction, since constants have nonzero sum and antipalindromes sum to zero. The dimension identity therefore identifies the **number of independent orthogonal extension classes** in the even-to-odd direction with the number of symplectic ones in the other direction at the very same length. It is an equality of dimensions, not a canonical pairing of the classes.
