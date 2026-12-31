# What even a pole at one would force

**Conditional reduction, for review.** The [degree-35 argument, §§4–7](https://github.com/jawest/langlands-atg/blob/48c3992f1074e3661231a8853488d550afbdf5e5/research/reductive-reciprocity/SYM4-TAIL-AND-DESCENT.md) rules out holomorphy at one under the three-way coincidence. What if we can prove only meromorphy, with an arbitrarily large pole at one? Then the non-tempered primes cannot be sparse, **even in any fixed multiplicative window**. The analytic step below uses a neighbourhood of the real point 1, not continuation on the entire vertical line.

## Statement

Use the assumptions of the [prime-tail note](SYMMETRIC-FOURTH-PRIME-TAIL.md) and suppose the three normalized symmetric fourths coincide. Write $C$ for their determinant-one descent to the base field $F$, $c_v$ for its good Satake parameter and $H$ for the character of dimension 35 in the degree-35 argument. Suppose the good Euler product $L^S_F(s,C,H)$, initially convergent far right, continues meromorphically along the real segment $[1,39/32]$ with **no real pole strictly above one**. The order at one is unrestricted.

Fix $\rho>1$. In either nonidentity Frobenius class $g\in U$ of the locally cyclic extension $K/F$ let $E_{x,\rho,g}$ be uniform averaging over good $v$ with $x<Nv\le\rho x$ and $\mathrm{Frob}_v=g$. They split into three primes over $L$. On them use the squared normalized fifth trace
$$
V^2=(X+1)X^2(X-2)^2=1+H(c_v),
$$
where $X$ is the adjoint trace at any prime above $v$. The expression is independent of the choice; so are the events $X>b$ for $b\ge3$, since the only unequal traces are the two order-five values.

Then

1. $\limsup E_{x,\rho,g}[V^2]<\infty$.
2. For each $3\le b<3+\sqrt{10}$, the lower relative density of primes with $X>b$ in these windows is strictly positive. In fact a positive fraction lies in **one fixed bounded interval** $b<X\le M$.
3. Thus zero relative frequency along even one sequence of these windows contradicts coincidence under the meromorphy hypothesis. The same applies to cumulative lower density zero, by taking windows inside the exceptional sequence of cutoffs.

This does not assert a prime number theorem for $H$, or that either analytic continuation or sparsity is known. The finite model in §7 of the degree-35 argument is compatible with the conclusion.

## A local positive-series lemma

Suppose $D(s)=\sum_{n\ge1}a_n n^{-s}$ converges for $\Re s>1$, $a_n\ge0$, and $D(s)-r/(s-1)$ is holomorphic near 1. Then for any fixed $\rho>1$,
$$
\sum_{x<n\le\rho x}a_n=O_{D,\rho}(x).
$$
Indeed set $h=\log\rho$. Choose $\delta>0$ small enough that the regular part is holomorphic near the closed segment $1+i[-2\delta,2\delta]$ and $\delta h<\pi$. Put
$$
\phi(t)=\left(\frac{\sin(\delta t)}{\delta t}\right)^2
=\int_{-2\delta}^{2\delta} k(u)e^{iut}\,du,\quad
k(u)=\frac{(2\delta-|u|)_+}{4\delta^2}.
$$
Use the continuous value at zero. For $\epsilon>0$, Fourier inversion and absolute convergence give
$$
\sum_n a_n n^{-1-\epsilon}\phi(\log n-T)
=\int k(u)e^{-iuT}D(1+\epsilon-iu)\,du.
$$
The pole contribution is $r\int_0^\infty e^{-\epsilon t}\phi(t-T)\,dt$. First let $\epsilon\downarrow0$ at fixed $T$; use monotone convergence on the left and uniform convergence on the compact frequency interval for the regular part. Now let $T\to\infty$. The regular integral vanishes by Riemann–Lebesgue, and the pole integral tends to $r\pi/\delta$. Taking $T=\log x$ and $m_\delta=\min_{[0,h]}\phi>0$ gives
$$
\limsup_{x\to\infty}x^{-1}\sum_{x<n\le\rho x}a_n
\le \frac{\rho r\pi}{\delta m_\delta}.
$$
An estimate on the positive real axis alone for $D(1+\epsilon)$ would not justify this fixed-window step.

## Application

Take $Z(s)=\zeta_F^S(s)^{35} L_F^S(s,C,H)$. Its good Euler logarithm has nonnegative coefficients since $H(c_v^k)\ge-35$ at every power. The spectral bounds and diagonal series of the degree-35 argument give convergence for $\Re s>39/32$. The no-pole assumption extends convergence of the logarithm to $\Re s>1$: at any real abscissa strictly above one, the exponential is at least one from the right, so holomorphy there precludes a zero. A local logarithm would then contradict Landau's theorem. This uses continuation along the ray from the original product.

Thus $D=-Z'/Z$ converges absolutely in $\Re s>1$ with nonnegative coefficients
$$
a_n=\sum_{(Nv)^k=n,\ v\notin S}(\log Nv)\big(35+H(c_v^k)\big).
$$
Meromorphy of $Z$ near 1 gives the lemma with $r=35+$ the signed pole order of the degree-35 product there, even if that order is large. Other complex poles or zeros off a sufficiently short segment do not enter.

At the primes in the specified class, $V^2\le35+H(c_v)$. All terms at unwanted primes and higher powers can be **dropped for this upper bound**. Chebotarev gives $(\rho-1)x/(9\log x)$ asymptotically for the class in the window, so we may take
$$
\limsup E_{x,\rho,g}[V^2]\le K=
\frac{9\rho r\pi}{(\rho-1)\delta m_\delta}.
$$

The low moments on the agreement locus persist in each fixed window by subtracting the two cumulative asymptotics, since $\rho$ is fixed. Apply the pointwise certificate of the prime-tail note to obtain
$$
\liminf E_{x,\rho,g}[X^4\mathbf 1_{X>b}]\ge c_b=(6-b+1/b)/5>0.
$$
For $X>3$, $V^2/X^5=(1+1/X)(1-2/X)^2\ge4/27$. Hence for $M>b$ the limiting upper contribution of $X>M$ to this fourth moment is at most $27K/(4M)$. It follows that
$$
\liminf E_{x,\rho,g}[\mathbf 1_{b<X\le M}]
\ \ge\ \frac{c_b-27K/(4M)}{M^4},
$$
positive for sufficiently large fixed $M$. Alternatively the [sharp moment trade-off](SHARP-PRIME-DENSITY-TRADEOFF.md) gives a stronger one-sided frequency bound from the same $K$.

## An independent growth obstruction

Even without continuation, let $N_b(x)$ be the number of primes in this window and class with $X>b$. The fourth moment and Hölder force
$$
\sum_{X>b} V^2 \ \gg_{b,\rho}\ (x/\log x)^{5/4} N_b(x)^{-1/4}.
$$
The sum is restricted to the same window and class. If $N_b(x)\le x^{\alpha+o(1)}$ on an unbounded sequence, $\alpha<1$, the abscissa of the nonnegative Euler logarithm of $Z$ is at least $1+(1-\alpha)/4$: use just these prime terms and the preceding bound. Equivalently a continuation regular at every real point above one up to the known convergence region is already impossible. For $\alpha<1/8$ this would even contradict the existing convergence to the right of $39/32$. The fixed-window lemma additionally treats sparsity with **no power saving**.
