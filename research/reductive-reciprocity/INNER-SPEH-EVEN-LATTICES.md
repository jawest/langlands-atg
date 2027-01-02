# Even length: no extra integral ambiguity within a rational class

**Conditional corollary for review.** Use the same signed seed, arithmetic hypotheses and fixed-lattice convention as in [the sharp odd-length count](INNER-SPEH-SHARP-LATTICES.md). Let $k=n+1\ge4$ be even. In contrast to that count, here $n$ is odd.

**Theorem.** Fix one rational realization $V$ over $E$. If two stable lattices in $V$ are integrally conjugate element by element, they are isomorphic as $\mathcal O[G]$-modules. Equivalently, in a family with pairwise integral conjugacy at density-one sets of good primes, **each rational isomorphism class accounts for at most one integral isomorphism class**.

The restriction to a single rational class matters. Distinct rational even-length companions exist by the [parity criterion](jl-parity-criterion/jl-parity-criterion.pdf). In odd length, rational ambiguity disappears, but integral ambiguity can grow without bound. In even length, any global ambiguity within such a family is already visible over the field.

## Proof

Identify the rational actions and transport the two lattices. Use §§1–3 of the [odd-length argument](INNER-SPEH-SHARP-LATTICES.md). Nothing there except the initial rational identification requires odd length. Let $\Gamma$ be its trace-free graph, $\mathfrak p$ the rational logarithmic algebra, and $d$ the parity sign. With $X$ any seed-scalar member of $\mathfrak p$ we have lattice isomorphisms
$$
 Q_t=\exp(tX)D(t)\exp(-tX),\qquad t\in\mathbf Q_3,
$$
with $D(t)$ scalar on the connected components of $\Gamma$. Indeed the proof of (1) there only uses that $\exp(tX)$ lies in the rational exponential group and has seed-scalar blocks, not that $X$ has degree one.

If $\Gamma$ is connected we are done by taking $t=0$. Otherwise we record two observations.

**The parity components.** If the two components are the two parities, $Q_0$ is a parity scaling. The projectors $(I\pm d)/2$ preserve each lattice. If $V$ itself preserves parity, the scaling already commutes with all of $V(G)$, as required.

Otherwise some odd-distance homogeneous scalar $X\in\mathfrak p$ is nonzero. To see this, write $V(g)=L(g)T_0(g)$ in the normalized splitting. Then $V([s,g])=\delta_4(L(g))L(g)^{-1}$ belongs to $V(P)$. In degree $a$ its logarithm equals $(4^a-1)(\log L(g))_a$ plus a Lie polynomial in lower degrees. Grading and induction imply $\log L(g)\in\mathfrak p$. If parity fails, some odd coordinate therefore occurs, and it is scalar since no trace-free edge joins the parities.

Let $P_*$ project to one parity. Write $Q_t=u_t I+\delta_t\exp(tX)P_*\exp(-tX)$. The conjugated projector is a polynomial of positive degree because $[X,P_*]\ne0$. The diagonal entries of $Q_t$ are bounded, and so are all entries, since these are isomorphisms of two fixed lattices. Hence $\delta_t\to0$ as $|t|_3\to\infty$. Some subsequential limit is a lower triangular lattice isomorphism with common nonzero scalar diagonal $u$. Comparing the induced lattices on the successive terminal graded quotients with the map $Q_0$, both parity factors of $Q_0$ have absolute value $|u|$. After dividing by $u$ they are units; the integral parity projections imply homothety.

**An isolated vertex in a full chain.** When all steps are active, §4 of the odd-length proof works for either parity of $n$. It leaves only the preceding cases or an isolated interior slot $h$ and its connected complement. For $X=J$ the scalar shift and $P_*=E_{hh}$ the top coefficient of its conjugate is
$$
             \frac{(-1)^h}{h!(n-h)!}E_{n0}.
$$
As in §6 there, a subsequential limit of $Q_t$ has form $uI+zE_{n0}$. Since $n$ is odd, averaging with its conjugate under $d$ kills the corner. The result $uI$ is an integral lattice map of unchanged determinant, hence an isomorphism.

**The remaining supports.** With a gap but also an active step, the argument of §5 of the odd-length proof applies through the exclusion of long runs. The only use of even $n$ there is the final contradiction for short runs. We do not need that contradiction: all runs now have at most two vertices, so every distance-two edge is mandatory by the defect inequalities. Thus the graph is connected or consists of the two parity chains. The same is true if every step splits. Both alternatives have been handled.

This proves the theorem. In the parity-preserving case independent rescalings of the two summands explain why one should state global integral **isomorphism**, not necessarily homothety. The argument concerns fixed integral lattices and does not prove a unique choice of lattice on an arbitrary rational representation.
