# Six dimensions: integral Frobenius rigidity without a shift

**Conditional proof for review.** Fix the seed of [the main paper](jl-monodromy/jl-monodromy.pdf). Consider any two realizations of its main theorem at length three over the same finite extension $E/\mathbf Q_3$. Assume the filtration and seed inputs of that paper, including the two special local strings. If Frobenius matrices are integrally conjugate on fixed stable lattices at a density-one set of good primes, the representations are isomorphic over $E$.

The conclusion is in characteristic zero. In particular, for two globally distinct realizations and any fixed pair of stable lattices, some **one finite precision** distinguishes them on a positive-density set of good primes. This uses the [compactness and Chebotarev argument](INNER-SPEH-INTEGRAL-RIGIDITY.md#4-bounded-conjugators-detect-the-first-differing-coefficient). We assume neither a polynomial shift nor global scalarity of the adjacent maps.

The point is that **a chain detects a product, a commutator detects a difference**. Together they recover two ordered edges, even if those edges are matrices.

## 1. The three slots

Use the filtration in §8 of the paper. With $R$ the seed and $\varepsilon$ the cyclotomic character, a graded vector-space splitting writes the action as
$$
 V(g)=
 \begin{pmatrix}
 I&0&0\\ A(g)&I&0\\ C(g)&B(g)&I
 \end{pmatrix}
 \mathrm{diag}(R(g),\varepsilon(g)R(g),\varepsilon(g)^2R(g)).
$$
Use primes for the other realization. The adjacent entries are cocycles in $\mathrm{End}(R)(1)$ and $dC=-B\smile A$. Write $P=\ker(R,\varepsilon)$; on $P$ the adjacent entries are additive.

At five the trace-free adjacent classes are coboundaries. Indeed $W=\mathrm{Ad}^0R$ has no local invariants in twists zero and one (use the monodromy centralizer and Frobenius on its line), so duality and Euler characteristic give $H^1(\mathbf Q_5,W(1))=0$. After local changes of splitting, the tame logarithm has shape
$$
 N=\begin{pmatrix}T&0&0\\aI&T&0\\D&bI&T\end{pmatrix},
 \qquad T=E_{12}.
$$
Here the scalar readings $a,b$ are the half-traces of the adjacent cocycles on the normalized tame generator. The lower-left block of $N^3$ is $TDT+3abT=(D_{21}+3ab)T$. The kernel of $N$ is determined by the equations $Tu=0,\ Tv=-au,\ Tw=-Du-bv$. Writing $u=u_1e_1$, the last solvability condition is $(D_{21}-ab)u_1=0$. Thus two blocks of length three force
$$
                         D_{21}=-3ab,\qquad ab\ne0.
$$
In particular, if both adjacent entries are one common scalar cocycle, the trace-free part of $C$ is a cocycle with nonzero local class. In this presentation passing to the logarithm preserves the lower-left reading: factor out the scalar exponential on the three slots, which commutes with the diagonal seed and the two-step term. A top coboundary for the unipotent seed changes no lower-left entry.

Scale the three graded pieces independently to normalize both scalar readings to one in each representation. Also make the two actions block diagonal on wild inertia at two. This uses successive averaging on a pro-two group, and does not change the scalar readings. As in the full-chain proof, fixed rational changes preserve uniform bounds on intertwiners and their inverses.

## 2. Two elementary tools

There is $p_*\in P$ with
$$
                 A(p_*)=B(p_*)=A'(p_*)=B'(p_*)=I.
$$
Indeed apply the [eight-conjugate averaging argument](INNER-SPEH-INTEGRAL-RIGIDITY.md#2-two-averaging-consequences) to the seed alone starting with tame inertia at five. It starts residually trivial with determinant one. On $\ker\varepsilon$ all four half-traces are additive and invariant under the wild conjugations. At iteration counts $2\cdot3^j$ the seed tends to the identity and the four readings to one. Compactness gives an element of $P$ with those readings. On $P$ the four matrix entries themselves are additive. Average their joint image over the wild dihedral group to remove the trace-free components. Division by eight is legitimate in the closed additive image, a $\mathbf Z_3$-module.

We also use the scalar-seed element $s$ of the same argument, with $R(s)$ scalar and $\varepsilon(s)=\alpha$ of infinite order. An $\mathrm{End}(R)(i)$-cocycle $Z$, $i=1,2$, vanishing on $P$ inflates from the joint seed-cyclotomic image. Centrality there gives
$$
                   (\alpha^i-1)Z(g)=(g-1)Z(s),
$$
so $Z$ is a coboundary. For $i=2$ the same holds if $Z$ only vanishes on
$$
                       K=\ker(A,B,A',B')|_P .
$$
Indeed $P/K$ is a compact additive subgroup in the four adjacent coordinates, on which $s$ acts by $\alpha$. A continuous additive map to weight two is $\mathbf Z_3$-linear, and equivariance gives $(\alpha^2-\alpha)Z|_P=0$.

## 3. The product reading

For $h\in K$, $p\in P$, compare the two actions at
$$
                           h\,p^{3^n}w_\delta
$$
where $w_\delta$ lifts one of the three dihedral matrices $r,s_0,rs_0$ on wild inertia (rotation and reflection notation). Fix a diagonal-entry functional $\ell$ in an eigenbasis of $\delta$. The six choices together separate two-by-two matrices: they give the trace and the trace pairings with the three trace-free axes.

Separate the two seed eigenvalues in the triangular action. On one three-dimensional block, after dividing by its seed eigenvalue and taking the finite logarithm, the result is
$$
 \begin{pmatrix}
 0&0&0\\
 \lambda_n a&0&0\\ y_n&\lambda_n b&0
 \end{pmatrix},\qquad
 \lambda_n=3^n,\quad a=\ell(A(p)),\quad b=\ell(B(p)),\quad y_n\to\ell(C(h)).
$$
Indeed the two eigenvalues of $\delta$ are distinct and fixed. Remove off-eigenline entries successively at distances one and two by dividing by their difference. The distance-one changes are $O(3^n)$ and do not change the diagonal readings. The distance-two change stays bounded and does not affect the limiting diagonal reading. The powers of the unipotent action of $p$ tend to the identity; taking the logarithm changes the top reading only by a product of adjacent terms. The same applies to the primed action.

If $a,b,a',b'$ are nonzero, an intertwiner $Q_n$ on this block preserves the full kernel flag. With diagonal $q_0,q_1,q_2$ in increasing slot order, one has
$$
 q_1=(a'/a)q_0,\qquad q_2=(a'b'/ab)q_0,\qquad
 q_2 y_n-q_0 y'_n=\lambda_n(b'(Q_n)_{10}-a(Q_n)_{21}).
$$
The fixed-lattice Frobenius comparison supplies bounded conjugators on all elements by compactness. The separated blocks still have bounded conjugators and inverses, so $|q_0|$ is bounded below. Consequently
$$
                  ab\,\ell(C'(h))=a'b'\,\ell(C(h)).                 \tag{1}
$$

With $p=p_*$ this gives $C=C'$ on $K$. Since commutators of $P$ belong to $K$, evaluation on $[p,p_*]=pp_*p^{-1}p_*^{-1}$ gives
$$
                  B(p)-A(p)=B'(p)-A'(p)\qquad(p\in P).            \tag{2}
$$

## 4. Why the product test is not vacuous

Suppose $C(K)=0$. The commutator formula first gives $A=B$ on $P$, then $[A(p),A(q)]=0$ for all $p,q\in P$. The span of their trace-free projections is invariant under the seed adjoint action. This action is absolutely irreducible: two conjugate nonzero special nilpotents with different kernel lines generate $\mathfrak{sl}_2$, and invariance under unipotent powers implies invariance under their logarithms. The span therefore vanishes, since otherwise it would be the entire noncommutative trace-free space.

Hence $A,B$ are equal scalars on $P$. The weight-one argument of §2 removes their trace-free parts and aligns their scalar representatives globally. This does not alter $C$ on $K$, where both adjacent entries vanish and the diagonal is the identity. Now the trace-free part of $C$ is a weight-two cocycle vanishing on $K$. By §2 it is a coboundary. Remove it by a top change of splitting. All off-diagonal entries are now scalar. On special tame inertia the logarithm becomes
$$
              N=I_3\otimes T+J\otimes I_2,
$$
where $J$ is strictly lower triangular with both first-subdiagonal entries one. The two summands commute, $T^2=0$ and $J^3=0$, so $N^3=3J^2\otimes T\ne0$. This contradicts the two length-three strings. Thus $C(K)\ne0$.

Its span is stable under seed conjugation since the adjacent entries vanish there and $K$ is normal. In $\mathrm{End}(R)=E\oplus W$ the summands are simple and inequivalent. A nonzero stable span thus contains the scalar line or $W$. Every eigenline reading $\ell$ is nonzero on either of those spaces.

## 5. Recovering both edges

For each reading choose $h\in K$ with $\ell(C(h))\ne0$. Given $p\in P$, apply (1) with $p_*^j p$ in place of $p$ for integer $j$. Excluding at most four values of $j$, we obtain
$$
 (j+\ell(A(p)))(j+\ell(B(p)))=(j+\ell(A'(p)))(j+\ell(B'(p))).
$$
The linear coefficient gives equality of the sums on each reading. The six readings separate matrices; combining with (2) proves $A=A'$ and $B=B'$ on $P$. The weight-one argument makes the differences global coboundaries. Align both representatives. On $P$ a lower unipotent change of splitting preserves the adjacent readings, and on $K$ it commutes with $I+E_{31}\otimes C(h)$. Thus both $K$ and the top equality there are preserved exactly. The top difference is now a weight-two cocycle vanishing on $K$, hence another coboundary. Removing it gives the asserted global isomorphism.

This proof does not invoke global adjoint Selmer vanishing to force scalar adjacent classes. The ordered filtration, local strings and seed properties remain inputs. Once the ordered filtration and seed hypotheses are supplied, only one special place is used. The calculation is specific to length three and is not an end-to-end Lean proof.
