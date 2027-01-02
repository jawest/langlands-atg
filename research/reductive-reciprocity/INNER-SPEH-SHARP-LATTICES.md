# The sharp integral multiplicity in odd length

**Conditional theorem for review.** Fix the signed seed of [§9 of the Jacquet–Langlands paper](jl-monodromy/jl-monodromy.pdf) and a finite extension $E/\mathbf Q_3(i)$, $i^2=-1$, with integer ring $\mathcal O$. Use exactly the allowed filtered realizations in §1 of the [parity criterion](jl-parity-criterion/jl-parity-criterion.pdf), with its arithmetic inputs. A member of a family consists of a realization and **one fixed stable lattice**. For each pair, suppose their actions at a density-one set of good Frobenius elements are integrally conjugate, with the isomorphism allowed to depend on the prime. We count isomorphism classes for a **single global integral** intertwiner. This is neither an automorphic multiplicity nor a count of rationally distinct representations.

Let $k=n+1\ge3$ be odd. Define
$$
 A(n)=\max\bigl(\{0\}\cup
  \{a\ge1: 2\cdot3^{a-1}\mid n,\quad 4\cdot3^{a-1}\le n\}\bigr).
$$

**Theorem.** The maximum number of classes in such a family is
$$
 \boxed{\#(\mathcal O/3^{A(n)}\mathcal O)=3^{[E:\mathbf Q_3] A(n)}.}
$$
For exponent zero the answer is one. The upper bound uses the parity criterion and the wild and cyclotomic normalization below. Attainment uses the signed localization theorem of §9. Neither direction needs a general higher odd-weight vanishing assertion. This is a paper proof, not a Lean verification.

| Length $k$ | 3 | 5 | 7 | 9 | 11 | 13 | 15 | 19 | 37 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Maximum over $\mathbf Q_3(i)$ | 1 | 9 | 9 | 9 | 9 | 81 | 9 | 81 | 729 |

The maximum need not increase with length. To hide a denominator $3^a$, a slot must be far enough from **both** ends in the cyclotomic grading. The first length with $9^a$ classes over the seed field is $1+4\cdot3^{a-1}$, not $1+2\cdot3^{a-1}$.

**Lower bound.** For $A(n)>0$ take $a=A(n)$ and $h=2\cdot3^{a-1}$ in [One rational representation, many integral forms](INNER-SPEH-INTEGRAL-FORMS.md), §§1–4. The correction jumps over slot $h$ and an element-dependent projector supplies the conjugators. For $A(n)=0$ use one realization from the main paper. We prove the upper bound in the rest of this note.

## 1. One graph for the entire family

By finite Chebotarev and compactness, comparison holds element by element on the original lattices: a failure would persist in a finite quotient on a nonempty union of conjugacy classes. Odd-length rigidity identifies all the rational representations with one $V$. Transport all lattices to that space and fix a reference lattice $\Lambda$. The following coordinates and graph are chosen **once**, not separately for each pair.

Use the complement of [the four-slot note, §1](INNER-SPEH-DEEP-MIXED.md) in the compact image of $(R,\varepsilon,V)$; its construction works in every length. Wild inertia acts by the same absolutely irreducible dihedral plane on each slot, the parity sign acts by $(-1)^i$, and an element $s$ with cyclotomic value 4 acts by a common scalar unit times $D_4=\mathrm{diag}(4^i I_2)$. In particular both parity projections and $D_4$ preserve all the lattices. Write $P=\ker(R,\varepsilon)$.

Let $\mathfrak p$ be the $\mathbf Q_3$-span of the logarithms of $V(P)$. It is a graded Lie algebra of strictly lower block matrices, and every sufficiently small exponential in it is in $V(P)$. Indeed the scaled commutator limit gives bracket closure, and the logarithm of a product of powers of a basis of actual exponentials has invertible derivative at zero. Integral 3-adic powering stays in the compact group. The grading is the eigenspace decomposition for conjugation by $s$, with distinct rational eigenvalues $4^d$ at distance $d$. See [the two-class argument, §3](INNER-SPEH-TWO-CLASSES.md) for details.

Wild averaging projects onto the seed-scalar blocks; subtracting gives the trace-free projection. Join $i$ and $j$ when some homogeneous trace-free member of $\mathfrak p$ has nonzero block there. Call this graph $\Gamma$. Choose one first-distance reading nonzero on all active steps, possible by avoidance of finitely many proper subspaces. It is seed-scalar by the adjacency theorem. Rescale the slots so it is
$$
 J=\sum_{i=0}^{n-1}\eta_i E_{i+1,i},\qquad \eta_i\in\{0,1\}.
$$
Here a scalar slot matrix is tensored with the seed identity. The rescaling over $E$ transports the rational Lie algebra as well as the lattices. The $\eta_i$ record **global** support. They are not the special local readings.

## 2. A family of compulsory lattice maps

For every other lattice $\Lambda'$ and every $t\in\mathbf Q_3$ there is an isomorphism of lattices of the form
$$
        U_t D(t) U_t^{-1}:\Lambda\longrightarrow\Lambda',
 \qquad U_t=\exp(tJ),
 \tag{1}
$$
where $D(t)$ consists of diagonal scalar blocks constant on each connected component of $\Gamma$. These maps are not asserted to be global intertwiners. They are uniformly bounded with bounded inverses since the space of isomorphisms of the two lattices is compact.

Here is the proof. A small pure repeated seed unipotent is available, with no prescribed depth. Adjoin to $P$ a special inertia element $\tau$ with $\varepsilon(\tau)=1$ and nontrivial unipotent seed, taking the closed subgroup generated by their images. This group is unipotent in a common refinement of the slot filtration, since every diagonal block is a power of the same unipotent. It is normalized by $s$ since $[s,\tau]\in P$. In its logarithmic space the degree-zero projection of $\log V(\tau)$ is therefore available. Exponentiating a sufficiently small nonzero multiple gives an actual $w$ with action $\widehat{I+N}$, where a hat denotes repetition, $N^2=0$ and $N\ne0$.

As in [the two-class argument, §4](INNER-SPEH-TWO-CLASSES.md), find $W_*\in\mathfrak p$ whose blocks are multiples of $N$ and nonzero exactly on the graph edges below the diagonal. Indeed a nonzero homogeneous trace-free coordinate pairs nontrivially with $N$ on some input by graded seed equivariance and adjoint irreducibility. Avoid all the kernels simultaneously and apply
$$
 \mathrm{Ad}(w)+\mathrm{Ad}(w^{-1})-2:\quad Y\mapsto -2\mathrm{tr}(NY)N
$$
blockwise. Fix $t$ first and shrink $W_*$ if needed. For $e_m=4^{3^m}$ and $\delta_e$ scaling distance $d$ by $e^d$, the expression
$$
 U_t\exp(W_*)\delta_{e_m}(U_t)^{-1}
$$
belongs to $V(P)$ for large $m$: it lies in $\exp\mathfrak p$ and tends to $U_t\exp(W_*)U_t^{-1}$ in the open neighborhood above. The matrix $U_t$ itself need not be integral or realized by an element of $P$.

Multiply the probe by $V(ws^{3^m})$. In $U_t$ coordinates it is $\exp(W_*)\widehat{I+N}V(s^{3^m})$. An intertwiner is lower triangular by separation of graded spectra. All blocks lie in $E[I,N]$ by successive Sylvester equations: the diagonal blocks centralize $N$, and at each positive distance conjugation by $I+N$ fixes the unique solution with the preceding blocks fixed. Modulo $EN$ the probe is diagonal with distinct entries, so the scalar quotient of the intertwiner is diagonal **before** taking a limit.

Let $m$ tend to infinity on a convergent subsequence. The limiting intertwiner in these coordinates commutes with $\exp(W_*)$ since it commutes with the repeated unipotent. Its scalar diagonal must be constant along each graph edge: the nilpotent parts disappear on multiplying by $W_*$, since $N^2=0$. Return to the original coordinates and average over the wild group. Each block goes to its scalar part, giving (1). This is an integral lattice map because eight is a unit; it is an isomorphism because averaging has not changed the determinant, by $\det(uI+vN)=u^2$ on the diagonal.

## 3. What the special logarithm forces

At one special prime write the normalized logarithm as in the parity criterion:
$$
 M=\begin{pmatrix}A&I\\B&A\end{pmatrix},
 \quad A e_i=a_i e_{i+1},\quad B e_i=b_i e_{i+2},\quad
 b_i-a_i a_{i+1}\ne0,\qquad M^{n+1}=0.
 \tag{2}
$$
Use the same slot scalings as in §1. A gap $\eta_i=0$ implies $a_i=0$, not conversely. The following implication uses the **span** of the second readings:
$$
 ((\mathrm{ad}\,J)^\ell B)_{ji}\ne0\quad\Longrightarrow\quad i,j
 \text{ are joined in }\Gamma .
 \tag{3}
$$

Indeed the trace-free second entries are cocycles, as their multiplication defects are scalar. Any $E$-linear relation on their restrictions to the first-step kernel $P_1\subset P$ descends to a coboundary by [weight descent, §2](jl-parity-criterion/jl-parity-criterion.pdf). Applying the [local lower tame functional](INNER-SPEH-TWO-COORDINATES.md) gives the same relation on $b$. Thus $b$ is in the $E$-span of the vectors obtained by applying seed linear functionals to the second trace-free readings on $P_1$. These are degree-two logarithm blocks since distance one vanishes there. Commuting with the scalar $J$ commutes with applying the functionals. Iterated brackets stay trace-free and in $\mathfrak p$, proving (3). We did not assume $B$ itself was an actual group reading.

For $j=i+2+\ell$ the coefficient in (3) is
$$
 \sum_{v=0}^{\ell}(-1)^v\binom{\ell}{v} b_{i+v}
 \left(\prod_{p=i}^{i+v-1}\eta_p\right)
 \left(\prod_{p=i+v+2}^{j-1}\eta_p\right).
 \tag{4}
$$
An empty product is one. This formula accounts for every term, including cancellations when there is more than one way to cross a gap.

## 4. The graph when every step is active

Here $b$ is nonzero: otherwise all the $a_i$ are nonzero by (2), and the upper-right extreme entry of $M^{n+1}$ is $(n+1)\prod a_i\ne0$. Consider just the graph given by (4), now the successive finite differences of $b_0,\ldots,b_{n-2}$ up to sign.

* A nonzero constant sequence gives the two parity components.
* A sequence supported just at $h-1$ gives the isolated vertex $h$ and its connected complement. Indeed all pairs strictly straddling $h$ occur and none incident to $h$.
* Otherwise the graph is connected.

For $n=2$ the first two descriptions coincide. For $n=3$ inspect the two possible length-two edges and the first difference. Induct on $n$. The prefix and suffix of $b$ give the induced graphs omitting the last and first vertices respectively. If either graph is connected then so is the whole: vanishing of all successive differences incident to the omitted endpoint would force $b=0$. A zero prefix or suffix gives singleton support. Otherwise both shorter sequences must be constant nonzero or singleton-supported. When $n\ge5$ they overlap in at least two coefficient positions, so the mixed case is impossible. Two singletons either coincide or give precisely the first and last positions. In the latter case vertex zero joins every vertex $2,\ldots,n-1$ and vertex $n$ joins every vertex $1,\ldots,n-2$, so the graph is connected. For $n=4$ the extra mixed case is $(1,1,0)$ up to reversal and scaling: the edges $02,13,14,04$ connect all vertices. This proves the list. Additional edges of $\Gamma$ can only merge components.

## 5. A gap forces connectivity

Suppose there is a gap and $\Gamma$ is disconnected. Color vertices with two colors, nonconstantly but constantly on edges. A run is a maximal interval of vertices connected by active steps.

**Crossing a gap.** At gap $i$ the coefficients $b_{i-1},b_i$, whenever defined, are nonzero by (2). Every vertex of the left run except its last has the color of $i+1$: the bracket from that vertex to $i+1$ in (4) has exactly one surviving term, using $b_{i-1}$. Similarly every vertex of the right run except its first has the color of $i$. The gap endpoints must have different colors. Otherwise both adjacent runs have one color, and this propagates across further gaps. To see the propagation, a nonsingleton run supplies a penultimate vertex joined to the first vertex across the next gap; if the intervening run is a singleton the distance-two edge across the two gaps does the same. Reverse for propagation to the left.

**Consecutive gaps.** If $i,i+1$ are gaps and step $i+2$ is active, the bracket from $i$ to $i+3$ equals $b_i\ne0$, whereas $i+3$ has the color of $i+1$, opposite to $i$. Reversing the argument excludes an active step just before two gaps. Thus either all steps are absent or there are no consecutive gaps.

**Long runs.** Suppose the left run of gap $i$ has at least three vertices and the right run at least two. Both $i-1$ and $i-2$ have color opposite to $i+2$. Their first and second brackets to $i+2$ must vanish. By (4) this gives
$$
 b_{i-1}-b_i=0,\qquad -2b_{i-1}+b_i=0,
$$
impossible. The two terms of the second equation are both needed. Reverse for the other orientation.

An interior singleton is now excluded unless every step is absent. Thus a long run can only have singleton neighbors at the outer boundaries. With singletons at both ends of a long run, the left gap forces all but its first vertex to have the color opposite to that first vertex, and the right gap forces the analogous condition from the other end. These are inconsistent at an interior vertex.

With just one singleton, take it on the right by reversal. Then the gap is at $n-1$. Vertices $0,\ldots,n-2$ have the color of $n$, opposite to $n-1$. Vanishing of successive brackets ending at $n-1$ gives $b_{n-3},\ldots,b_0=0$ in that order. The final $b_{n-2}$ is nonzero and the preceding defects force $a_0,\ldots,a_{n-2}\ne0$. Since $a_{n-1}=0$, a path contributing to the extreme entry of $M^{n+1}$ must use the last lower transition. The upper transition before it has $n-1$ possible positions and the final upper transition is forced. The result is
$$
 (n-1)b_{n-2}\prod_{i=0}^{n-3}a_i\ne0,
$$
contrary to (2). Reversal here amounts to reversing the paths and interchanging the two copies.

**Short runs.** The remaining active steps, if any, all start in one parity: every run has at most two vertices and every interior run has two unless all steps are absent. Thus all $b_i\ne0$. In an extreme path from lower slot zero to upper slot $n$ the number of one-step moves is even since $n$ is even. There cannot be two: successive one-step moves start in opposite parities. The only remaining path alternates an upper and a lower transition, ending with an upper one. Its coefficient $b_0 b_2\cdots b_{n-2}$ is nonzero, again impossible.

This proves connectivity for every admissible non-full pattern.

## 6. Two denominators, one count

If $\Gamma$ is connected, (1) gives homothety. Otherwise we are in the full-chain case. Write $D(t)=u_t I+\delta_t P_*$ where $P_*$ projects either to one parity or to the isolated vertex $h$. The corner of $U_t P_* U_t^{-1}$ is a nonzero constant times $t^n$: for the isolated vertex the coefficient is $(-1)^h/(h!(n-h)!)$, and for one parity the binomial terms have the same sign. All other entries have smaller degree. By boundedness in (1), $|\delta_t|=O(|t|^{-n})$ as $|t|_3\to\infty$. A subsequential limit gives an isomorphism $uI+zE_{n0}$ with $u\ne0$.

After homothety, therefore,
$$
 \Lambda'=(I+zE_{n0})\Lambda.
$$
The induced lattices in the graded quotients of the terminal flag agree, since the corner acts trivially there. Consequently the two factors of the diagonal map at $t=0$ in (1), after the same homothety, are units. In the parity case the parity projectors preserve the lattice and we are done. For the remaining case divide by the common unit away from $h$, obtaining
$$
 \Lambda'=(I+\delta E_{hh})\Lambda,\qquad 1+\delta\in\mathcal O^\times .
$$
Compose with the inverse corner map and subtract identity. The cross product vanishes, so
$$
                  \delta E_{hh}-zE_{n0}\in\mathrm{End}_{\mathcal O}(\Lambda).
$$
Multiplying on the left by $D_4-4^n I$ and on the right separately by $D_4-I$ shows that both
$$
           (4^h-4^n)\delta E_{hh},\qquad(4^h-1)\delta E_{hh}
$$
are integral. For odd $h$, using the parity sign minus identity on the right instead gives a unit factor, hence no ambiguity. For even $h$ the smaller valuation is
$$
 a_h=\min(1+v_3(h),1+v_3(n-h)).
$$

Let $\mathfrak I=\{x\in\mathcal O:xE_{hh}\Lambda\subseteq\Lambda\}=\varpi^b\mathcal O$. With $e=v_\varpi(3)$ the allowed $\delta$ lie in $\varpi^{\max(0,b-ea_h)}\mathcal O$. Parameters congruent modulo $\mathfrak I$ give the same lattice: compose the two diagonal maps, using that $1+\delta$ is a unit. The number of classes is therefore at most
$$
 \#(\mathcal O/\varpi)^{\min(b,ea_h)}\le \#(\mathcal O/3^{a_h}\mathcal O).
$$
This uses the same $\Lambda$ and the same $h$ for every comparison, even if the family was not assumed finite.

For $a_h\ge a$ both $h$ and $n-h$ must be positive multiples of $2\cdot3^{a-1}$. This is possible precisely when that integer divides $n$ and twice it is at most $n$. Maximizing now gives $A(n)$, as claimed.

The argument bounds the number of **global lattice classes under elementwise comparison**. It does not bound the number of lattices in a rational representation without that comparison, nor does it impose simultaneous comparison at bad places. For the attaining examples [two local elements](INNER-SPEH-LOCAL-PAIRS.md) already distinguish all members at each distinguishing place.
