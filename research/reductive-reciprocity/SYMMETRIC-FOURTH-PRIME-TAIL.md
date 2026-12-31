# Three adjoints in one symmetric-fourth fibre: a test on primes

**For review.** This note compares the [analytic referee report](https://github.com/jawest/langlands-atg/blob/5cb2b47216df727f8082399a46c21c8a05625890/research/reductive-reciprocity/ALIGNED-ADJOINT-ANALYTIC-REFEREE.md) and the [symmetric-fourth fibre argument](https://github.com/jawest/langlands-atg/blob/619497526229f47b56787e4548a20a5673cfd7d9/research/reductive-reciprocity/SYM4-FIBRE-THREE-ADJOINTS.md) with [Aligned adjoints (AM), §§1–4](https://github.com/jawest/langlands-atg/blob/ba79d449a40974ab6ceaed610f64106032f3d7f7/research/reductive-reciprocity/ALIGNED-ADJOINT-MOMENTS.md). The result below does **not** use the proposed global symmetric-cube twist theorem, higher symmetric powers, or an assumed Ramanujan bound.

## A necessary condition for coincidence

Take the locally cyclic extension $K/F$ with group $C_3^2$, a line $U$, $L=K^U$ and $\theta$ generating $\mathrm{Gal}(L/F)$. Write $\eta$ for the character cutting out $K/L$. For a unitary cuspidal representation $\pi$ of $\mathrm{GL}_2/L$, write $\pi_i=\pi^{\theta^i}$, $A_i=\mathrm{Ad}(\pi_i)$, $B_i=\mathrm{Sym}^4(\pi_i)\otimes\omega_i^{-2}$, for $i=0,1,2$, where $\omega_i$ is the central character of $\pi_i$. Assume the $A_i$ are cuspidal, pairwise unrelated by Hecke twisting, and remain cuspidal over $K$; assume the $B_i$ are cuspidal.

Fix **either** nonidentity $g\in U$. Write $E_x$ for ordinary uniform averaging over good primes $w$ of $L$ of norm at most $x$ with Frobenius $g$ in $K/L$. Write $X_i$ for the adjoint trace at $w$. Let $D$ denote agreement of all three traces.

**Claim.** If two $B_i$ coincide, all three do. Then for each $i$ and $3\le b<3+\sqrt{10}$,

$$
\liminf_{x\to\infty} E_x[X_i^4\,\mathbf 1_{X_i>b}]
\ \ge\ \frac{6-b+1/b}{5}.
$$

In particular the contribution from $X_i>3$ is at least $2/3$ in the limit inferior. The total fourth moment tends to $3$, so **at least $2/9$ of its mass** must come from primes with $X_i>3$. This does not lower-bound the density of those primes. For every such threshold there must be infinitely many primes exceeding it. The disagreement event $D^c$ (meaning **not all equal**, not pairwise distinct) has relative natural density $3/5$. These statements also hold over primes of $F$ of Frobenius $g$ using the common trace on $D$ for the tail: each such prime splits into three conjugate primes in $L$ of the same norm. Outside $D$ every trace is less than 3.

### 1. Getting the moments on ordinary primes

At a good prime power use $X_i(w,k)=1+u_i^k+u_i^{-k}$ for the Satake ratio $u_i$. Put $q_2(X)=X^2-X-1$. For a pair of distinct indices the inputs needed are the pairings of $1,A_i,B_i$ with $1,A_j,B_j$, the diagonal pairings, and the pairing of $P_{ij}=\pi_i\boxtimes A_j$ with $P_{ik}$ for distinct $i,j,k$ (here $k$ is an index). These are all unitary cusps, with the tensor-product assertions as in AM §3. For this last pair the trace product with conjugation is $(1+X_i)X_jX_k$.

Here are details of the passage from logarithmic to ordinary moments. Apply the indicator of $\mathrm{Frob}_w^k=g$ to powered trace pairings, expanding it by the three cyclic characters. Use the negative logarithmic derivatives of the partial Rankin–Selberg functions, so the weights are $\log Nw$ with cutoff $(Nw)^k\le x$. At $\Re s=1$ the pole test has no imaginary translates: in each same-rank pairing the central characters agree before the finite twists (for the two rank-six transfers they are both $\omega_i^3$). A nonzero norm twist cannot be finite order. The no-self-twist and no-cross-match calculations of AM §§2–3 apply. In particular:

* $A_i$ has no $\eta$ self-twist by base change; $B_i$ has none by rank. A cubic match of self-dual lifts forces equality and a self-twist.
* The vertical logarithmic norm of $P_{ij}$ is $E(1+X_i)X_j^2=1$, excluding a cubic self-twist. Duality then rules out a nontrivial cubic match with $P_{ik}$. An untwisted match would force the shifted triples to be constant or permutations of $(t,0,0)$, by cancellation and rotation. In the common-$B$ case a zero shifted coordinate means ratio **of order two**. The full $B$ spectrum generates that same order in each coordinate. Thus only constant triples survive, contradicting $E(X_i-X_j)^2=2$ in the vertical logarithmic mean.

For clarity apply Wiener–Ikehara first to the squared absolute value of a trace or of a sum or difference of the two traces in a pairing, restricted by the same powered indicator. The coefficients are nonnegative, the Dirichlet series converges far to the right and the usual pole theorem with [Shahidi nonvanishing](https://www.math.purdue.edu/~fshahidi/articles/Shahidi%20%5B1980%2C%203pp%5D---On%20nonvanishing%20of%20L-functions.pdf) gives regularity on and to the right of the boundary after subtracting the simple pole. Landau gives convergence on the open half-plane. Polarize to recover the pairings (use phases if needed). The residue is $1/3$ for an equal pair and zero otherwise. In this calculation the two rank-six individual norms use the same pole test; their trace squares are of degree at most three in the adjoint traces.

**Removing powers is justified here, not automatic.** Set $q=Nw$, $R_i=\max(|u_i|,|u_i|^{-1})$. [Blomer–Brumley, Theorem 1](https://arxiv.org/pdf/1003.0559#page=2) gives $R_i^4\le q^{7/8}$. Also $R_i^4\ll 1+X_i(w,1)^4$ by unitarity (a non-tempered ratio is positive real). All the needed terms are bounded in absolute value by a constant times $1+\sum_i R_i^{4k}$. Therefore for each $i$,

$$
\sum_w\sum_{k\ge2}\frac{(\log q)R_i^{4k}}{q^k}
\ll\sum_w\frac{(\log q)(1+X_i(w,1)^4)}{q^{1+1/8}}<\infty .
$$

The last sum converges by $X^4\ll 1+q_2(X)^2$ and absolute convergence of the diagonal Rankin series for $B_i$ strictly right of one. Convergence with the log weight follows also by shrinking $1/8$ slightly in the unweighted series. Thus the omitted terms through $x$ are $o(x)$ by splitting at a fixed cutoff and then taking the tail. Partial summation and division by the prime count give the asserted ordinary averages. This argument does not discard powers for arbitrary unbounded tests.

### 2. A movable threshold

The first five marginal moments are $(1,0,1,1,3)$ by the Gram matrix of $1,X_i,q_2(X_i)$. Also $E_xX_iX_j$ and $E_xX_i^2X_j$ tend to zero for $i\ne j$, and the rank-six pairing now gives zero limiting triple moment.

Off $D$, equality of the five-dimensional spectra forces the three values to be a permutation of $(r,r,1-r)$ with $r^2=r+1$ (the order-five collision). Sum $(X_i-X_j)^2$ over the three unordered pairs and then repeat with each term multiplied by the remaining $X_k$. The pointwise results are $10$ and $10r$ off $D$, zero on $D$. Their limiting means are $6$ and $0$. Subtracting the swap contributions, using cyclic symmetry since $K/F$ is abelian, gives

$$
\lim E_x[\mathbf 1_D(1,X_i,X_i^2,X_i^3,X_i^4)]
=(2,-1,1,0,6)/5.
$$

Use the polynomial $p_b(X)=(X+1)(X-b)(X+1/b)^2$. On $[-1,b]$ it is nonpositive. For $X>b\ge3$, divide by $X^4$ and apply $1+y\le e^y$ to the four factors: the product is at most $\exp((1-b+2/b)/X)\le1$. Its integral on $D$ tends to $(6-b+1/b)/5$, proving the claim. The shift $1/b$ is optimal among $(X+1)(X-b)(X+a)^2$: the numerator of the resulting mean is $6-b+2a-ba^2$. No optimality over all methods is asserted.

## Corrections before integration

* **Analytic report.** In AM §3 and the report's shifted-triple argument, $X=-1$ gives $u=-1$, not order three. In the report's G1 take the component of the intersection containing the real ray; the intersection itself need not be connected. For G2 nonnegative *untwisted* diagonal coefficients suffice: a zero at a putative abscissa cannot occur since the exponential is bounded below there. Use Cauchy–Schwarz for twists. In AM §5, $8/25<1/3$; use $x=-1/2$, giving $K_7(x,x)=68933/16384$ and $8/K_7^2>1/3$.
* **Fibre report, Theorem 1.** The important step is global multiplicity, not a choice of local signs. Keep the Arthur inputs explicit. For the local exterior-square comparison cite Kim with Henniart's *Sur la fonctorialité, pour GL(4), donnée par le carré extérieur* (2009), as in [Gee–Taïbi, p. 50 of the PDF and bibliography, Hen09](https://www.numdam.org/item/10.5802/jep.99.pdf#page=50). Use $L$ throughout for the ground field of descent. With $\chi^2=(\omega'/\omega)^3$, already $\mu=\chi\omega/\omega'$ has $\mu^2=\omega'/\omega$ and $\mu^3=\chi$. No further central-character adjustment is needed.
* **Theorem 3.** With a unitary isobaric fifth lift the two case-(b) poles in [Ramakrishnan, Theorem A](https://arxiv.org/abs/1503.08242) force distinct degree-six cuspidal constituents in degree six, impossible. For more general isobaric terminology justify the unitary normalization and the pole step rather than silently presuming them. Specify equality of local factors outside a finite set when using a partial Euler identity.
* **Finite law.** The 24 supplied checks pass. The untested squared norm of the normalized symmetric-fifth trace is **5**, not $33/5$. Indeed the trace is $tX(X-2)$, so the diagonal contribution is $(2/5)\sum_x w_x(x+1)x^2(x-2)^2=22/5$ with the conditional weights of §4, and the swaps add $3/5$. Delete the non-integrality argument. The law witnesses only insufficiency of the specified 64 identities and extra tested moments, not impossibility of every argument with known lifts. It is not an automorphic example.
* **Mixed mean.** To justify the converse for the symmetrized test, if the $B_i$ are distinct, $E X_i^2X_j^2=1$ and $E(q_2(X_i)+q_2(X_j))^2=2$. Cauchy–Schwarz bounds the absolute limsup of the two-direction average by $1/\sqrt2$. If the $B_i$ coincide the mean is 1 as in the fibre note. Use the plain logarithmic means for this comparison.

General Maass separation remains open. This is a paper argument for review, not a Lean check or a change in group completion.
