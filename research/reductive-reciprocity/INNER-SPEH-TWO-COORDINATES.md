# Two local strings and a bilinear obstruction

Draft for scrutiny. Companion to [Realizing monodromy after Jacquet–Langlands transfer](jl-monodromy/jl-monodromy.pdf), §§3–5 and 8, and the [odd-twist calculation](INNER-SPEH-ODD-OBSTRUCTIONS.md). We now let **each arrow vary separately**. This gives a sharp dichotomy at the first odd obstruction. It does not compute the actual global cups.

Work over the coefficient field $E$ of the seed there. Keep $G=G_{\mathbf Q,S}$, $S=\{2,3,5,17,\infty\}$ and $W=\mathrm{Ad}^0 R_0$. For $a=(a_5,a_{17})\in E^2$, write $c(a)$ for the Kummer combination of $5,17$ with these coefficients. Set

$$
 U=H^1(G,W(2)),\qquad L:U\longrightarrow E^2
$$

by restriction to the two special primes, in the generator coordinates of §8 (tame lower-left entry one). $L$ is onto. Put

$$
 C_m(a,y)=c(a)\smile y,\qquad y\in H^1(G,W(m-1)),\qquad
 C_m(a,y)\in H^2(G,W(m)).
$$

For odd $m\ge3$ the target has dimension at most one by the companion calculation. At $m=3$ call a cup **diagonal at one place** if for some $q=5$ or $17$ and fixed nonzero $w$ it is exactly

$$
                C_3(a,y)=a_q L_q(y) w
$$

for every $a,y$. This is a special *global* factorization, not the local cup at $q$ (the latter has zero target).

**Proposition (conditional lifting and a converse).** Consider **all** realizations for the fixed seed as in Theorem 2 of the note. Its [Theorem 14](jl-monodromy/jl-monodromy.pdf#page=10) forces the ordered filtration by $R_0(0),\ldots,R_0(k-1)$ with higher indices subobjects. This step uses no hypothesis on odd obstruction groups. The adjacent classes are automatically scalar Kummer classes $c(a_i)I$, allowing a different pair $a_i$ at every step (see below).

* If $C_3$ is not diagonal at one place, the degree-three obstruction can be killed with the desired local strings, for every odd $k\ge3$, over $E$ itself. More precisely we construct global actions modulo arrows of distance four or more, matching truncations of the full local models.
* For every odd $m\ge5$ with nonzero target, suppose $C_m$ is not the zero pairing. Then the preceding constructions lift to genuine crystalline-at-three realizations of the theorem of the note, still over $E$. This is a finite list of hypotheses by the odd-twist calculation. For a single $k$ only $m<k$ matter.
* If $C_3$ is diagonal at one place, then **even without the higher-cup hypothesis**, any odd length $k$ realization for this seed requires $E$ to contain some $((\zeta-1)/(\zeta+1))^2$ for a nontrivial $k$th root of unity $\zeta$. This is also sufficient by the shifted construction. Thus no one finite coefficient field works in this case for all odd primes $k$.

Even lengths were already realized over $E$. The hypotheses above have not been resolved for this seed. The negative branch would now be an obstruction for every realization in Theorem 2, not just for the polynomial construction. It does not address a change of seed.

## 1. The obstruction in coordinates

First consider the trace-zero part of an adjacent extension. Its class lies in $H^1_f(\mathbf Q,W(1))$: it is finite at three by crystallinity, and local $H^1$ at $2,5,17$ is zero by the invariant calculations for $W(1)$ and $W$. This Selmer group is zero. Indeed the dual finite Selmer group for $W$ vanishes by [Newton–Thorne, Theorem B(1)](https://arxiv.org/pdf/1912.11265#page=2) as in the companion calculation. The Poitou–Tate dimension formula for the difference of finite Selmer dimensions has zero global invariant terms, zero contributions away from three and infinity, and contributions
$$
  \dim D_{\rm dR}(W(1))/\mathrm{Fil}^0=2,\qquad
  -\dim W(1)^{c_\infty=1}=-2
$$
at three and infinity respectively (oddness of the seed). The scalar part is Kummer, with no valuation at three by crystallinity and none at two by the zero monodromy there. Indeed a nonzero scalar monodromy on this subquotient would contradict the vanishing on the whole representation. This proves the assertion for actual realizations; the truncated constructions below choose precisely such classes.

Number the slots $0,\ldots,k-1$ and filter the strictly triangular matrices by distance. The kernel at distance $r$ is a direct sum over $i\to i+r$ of $(E\oplus W)(r)$, with the action from the diagonal. The obstruction at each stage is the class of the multiplicativity defect of any lift; it is a two-cocycle by associativity, and changing the lift changes it by a coboundary. All splittings of coordinates here are continuous.

Scalar obstructions vanish for $r\ge2$. Indeed for the dual $E(1-r)$ the rational finite local invariants vanish. The kernel of rational localization on $H^1$ is zero: for even $r$, the mod-three dual has Kummer basis $2,3,5,17$, detected by valuations at those primes, and there are no local residual invariants (at three use inertia). For odd $r$, the residual dual is trivial. Its global classes are detected at three: an abelian cubic extension cannot ramify at $2,5,17$ since their unit groups have no cubic quotient; an everywhere unramified cubic is impossible. In this last case take care with torsion: the integral global and local-at-three torsion subgroups correspond under restriction, since the images of the cyclotomic character globally and at three coincide. In the integral preimage of the rational kernel subtract global torsion to make restriction zero. If a nonzero free class survives choose it primitive modulo torsion (the preimage is saturated). It still reduces nontrivially, a contradiction. This proves the scalar assertion by Poitou–Tate with modified real terms, as in §3.

At distance two the product of adjacent entries is scalar. Choose scalar primitives and take arbitrary trace-zero classes $y_i\in U$, $0\le i\le k-3$. At distance three only two terms enter the trace-zero defect, so the equations are

$$
           C_3(a_{i+2},y_i)-C_3(a_i,y_{i+1})=0
                   \qquad (0\le i\le k-4).
$$

The minus sign is graded commutativity with the scalar class. No scalar primitive contributes to this component. At either prime use the basis and tame coordinate of §4. Write $a_i$ temporarily for its coordinate there, and $b_i=L_q(y_i)$. The desired local logarithm on the two copies of the slot space is

$$
 N=\begin{pmatrix} A&I\\ B&A\end{pmatrix},\qquad
 Ap_i=a_i p_{i+1},\qquad Bp_i=b_i p_{i+2},
$$

with out-of-range terms zero. The first copy is one degree higher. This is an actual local model: use the diagonal Frobenius of the graded pieces and exponentiate the logarithm on tame inertia. To see the match through degree two, normalize scalar Kummer representatives locally by scalar basis changes in distance one. This leaves the distance-two trace-zero classes unchanged. Dividing the model by the graded action, the distance-two trace-zero class has tame derivative $b_i E_{10}$, hence the asserted coordinate. The scalar $H^1$ in distance two is zero here. Higher local changes are unique up to conjugacy as $H^1$ vanishes in all distances $\ge3$ by local duality and Euler characteristic (§8). Thus the same logarithm also tests necessity for an actual extension.

The two required tests are

1. $d_i=b_i-a_i a_{i+1}\ne0$ for all $i$;
2. the bottom-to-top entry of $N^k$ vanishes.

Indeed the kernel is the graph of $-A$ on $\ker(B-A^2)$, and the second test is the only possible entry in degree $k$. This gives exactly two strings of length $k$, with the required starting degrees.

## 2. Solving the distance-three equations

We may require every $a_i$ (again a pair) to avoid any prescribed finite collection of lines in $E^2$. This extra freedom will matter when lifting. Only odd $k$ are needed.

**Free adjustment.** If $C_3$ is nonzero on $E^2\times\ker L$, choose a common generic $a$ for all arrows. The functional $C_3(a,-)$ maps $\ker L$ onto the target, so make all its values zero while prescribing both local coordinates arbitrarily. For zero $C_3$ there is nothing to adjust. At each prime take $a_i=a_q\ne0$, $b_0=-k a_q^2/(k-2)$ and the other $b_i=0$, as in the sparse example of §8.

Otherwise a nonzero cup factors as a bilinear form $C(a,b)$ on two planes, after choosing a basis in the target.

**Both columns nonzero.** Choose a common generic $a$ with both coordinates nonzero. Normalize each local one-step shift to one by rescaling its slots, so the normalized two-step weights are $b_{i,q}/a_q^2$. Both coefficients of the functional on these normalized coordinates are nonzero. Thus for some $s\ne0$ we may take the two sequences

$$
            -3+\delta_i,\qquad -3+s\delta_i
$$

since the functional will be constant along this line. We need both sequences to pass the local tests. This is a small simultaneous interpolation problem.

For normalized weights $b_i$, let $f_n$ be the first-copy coefficient after $n$ steps from the lowest vector in the second copy. Then
$$
 f_1=1,\quad f_2=2,\quad
 f_{i+3}=2f_{i+2}+(b_i-1) f_{i+1}.
$$
This follows by eliminating the second-copy coordinate. Three consecutive weights $-3$ multiply the state by $-8$, so a solution of length $r$ extends to length $r+3$. Use the following starting lists, taking $u\in E^\times$ generic and $p=1+1/s$:

| $r$ | $(\delta_0,\ldots,\delta_{r-3})$ |
|---|---|
| 3 | $(0)$ |
| 5 | $(u,4p,-16/(su))$ |
| 7 | $(4p-u-16/(su),u,0,0,16/(su))$ |

At length five the value for weights $-3+\lambda\delta_i$ is $-16+16p\lambda-16\lambda^2/s$; at seven it is $64-64p\lambda+64\lambda^2/s$. Both vanish at $\lambda=1,s$. No entry $\delta_i$ is forced to be $4$ or $4/s$, so the rank tests hold after excluding finitely many $u$. The lists cover all odd lengths by appending triples.

**Just one nonzero column.** Relabel the primes $P,Q$ so that $C(a,b)=h(a)b_Q$. Outside the excluded diagonal case $h$ has nonzero $P$ coefficient. Set all $b_{i,Q}=1$ and require $h(a_i)$ constant. At $Q$, write $t_i=a_{i,Q}$. The bottom-to-top polynomial is affine separately in each $t_i$ since a path never uses the same one-step edge index twice. When $t_i=0$ for $i\ge2$ it is $1+3t_0t_1$: either use only the alternating path or take the first two scalar shifts, with three positions for the single change from second to first around those shifts. Thus at $t_0=1,t_1=-1/3$ all rank tests hold and the coefficient of $t_0$ is nonzero. Vary $t_1,\ldots,t_{k-2}$ generically and solve linearly for $t_0$; all $t_i$ can now be nonzero and all rank tests persist.

Choose the common value of $h(a_i)$ generically. Since each $t_i\ne0$, this allows every pair to avoid the prescribed lines and both axes. At $P$ rescale the nonzero one-step weights individually to one and use the sparse solution there (undo by multiplying the normalized $b_{i,P}$ by $a_{i,P}a_{i+1,P}$). This proves the positive assertion at distance three.

## 3. The higher equations

For each relevant odd $m\ge5$ with nonzero obstruction space exclude the proper subspace of $a$ for which $C_m(a,-)=0$. This is possible under the hypothesis. Suppose a lift through distance $m-1$ has been made. Modify the top entries by arbitrary classes $z_i$ in $H^1(G,W(m-1))$. As before, the change at distance $m$ in the trace-zero obstruction at index $i$ is
$$
 C_m(a_{i+m-1},z_i)-C_m(a_i,z_{i+1}).
$$
Starting with $z_0=0$, choose $z_{i+1}$ in turn to kill each obstruction. This works because the second functional is onto a line and earlier equations are unchanged. Even distances $\ge4$ have no obstruction by §3 of the paper. None of these changes affects the local targets at $5,17$. At two the scalar adjacent classes vanish locally and all higher local $H^1$ vanish.

At three all adjacent extensions are crystalline. Induct on **all contiguous intervals** of the filtration, not on shifted copies of one quotient. For the extension by its last slot, the restriction to the shorter tail is crystalline by induction. In the Hom sequence of §5 the kernel for an interval of length $r+1$ is $(\mathrm{End}\,R_0)(r)$, $r\ge2$. All its local $H^1$ is finite by the filtration and dual invariant calculation there. Right exactness of finite $H^1$ on crystalline coefficients then proves crystallinity just as in §5. This finishes the conditional construction.

## 4. Why precisely the excluded diagonal cup is dangerous

At its prime the equations force $a_{i+2}b_i=a_i b_{i+1}$, i.e. $AB=BA$. Equivalently $a_{i+2}d_i=a_i d_{i+1}$. Since no $d_i$ vanishes, any zero $a_i$ forces zeros throughout its parity, so $A^2=0$. In that case writing $N=AI+J$ with $J$ off diagonal, the top-right block of $N^k$ for odd $k$ is $B^{(k-1)/2}$: the term with one $A$ is diagonal. This is nonzero since now all $b_i=d_i\ne0$.

Hence all $a_i$ are nonzero. Rescale to $A=x$ the unit shift. Commutation forces $B=zx^2$ for a single $z$. The local calculation of §4 gives exactly the root-of-unity condition stated above. Conversely the shifted construction realizes it at both primes. For prime $k$ the field generated by the squared ratio contains $\zeta+\zeta^{-1}$, and a fixed finite extension of $\mathbf Q_3$ cannot contain these for unbounded primes (even a quadratic extension would have to contain $\zeta$, bounding the order by the residue cardinality minus one for $k\ne3$).

Thus a one-dimensional obstruction need not force a growing field. What matters at distance three is **which two local coordinates its cup pairs**. It remains to determine whether the arithmetic of the seed forces any such factorization, and to control higher obstructions for which all the indicated cups vanish.
