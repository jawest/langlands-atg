# A bounded Hecke correlation that projects onto the full E₈ system

**Conditional reduction, not an occurrence proof.** In the [compact mixed-cubic test](E8-COMPACT-CUBIC-DETECTOR.md) one can replace exact eigenvalue matches by a single bounded correlation. Its limit is an idempotent, not just a number that might be small. The unresolved step is to show it is nonzero **without first assuming the desired transfer**. We also give an explicit false-positive bound for approximate matches.

Use the same fixed level, coefficients, degree-120 cohomology $B$ and normalized adjoint Hecke operator $T_v$. Write $c_v$ for the adjoint character of the full bounded target $x$ at a good Frobenius. Write
$$
 \mathcal A_\sigma(f)=
 \frac{\sum_{v\ {\rm good},\,f_v=1} q_v^{-\sigma}f(v)}
      {\log(1/(\sigma-1))},\qquad \sigma\downarrow1,
$$
where $f_v=1$ means absolute residue degree one. Omitting finitely many places does not change a limit of bounded functions. Use the cohomology decomposition into discrete summands, on which the commuting good spheres act by scalars. The adjoint operator is self-adjoint in a compatible Hilbert metric: the spherical involution gives the dual representation, and the adjoint is self-dual. We use the [bounded Arthur indices at these exteriors](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L279-L325) and [prime orthogonality](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VII/paper.tex#L1846-L1872) as inputs. The ordinary coordinates and the commuting Arthur homomorphism must be kept separate.

## 1. A product or a match

Let $U$ be the compact real form of $E_8(\mathbf C)$. Conjugate compact images into $U$. Fullness makes the target closure all of $U$: the complexified Lie algebra of the connected compact closure has dimension 248 by Zariski density. For one spectral rival $(r,j)$ write $C$ for the compact closure of $r$ and $P\subset U\times C$ for the joint compact closure of $(x,r)$. Then either

* $P=U\times C$, or
* $j$ is trivial and $r$ is conjugate to $x$.

Indeed $\{u:(u,1)\in P\}$ is closed normal in the connected simple centreless $U$. If it is $U$ we have the product. Otherwise the projection to $C$ is an isomorphism and $C$ surjects onto $U$. Since $C\subset U$ it has full dimension, hence equals $U$. A surjective endomorphism of $U$ has discrete central kernel, hence is an automorphism. It is inner because E₈ has no diagram symmetry. The commuting Arthur image is then trivial. This argument does not assume $C$ connected. Nor is mutual independence of different rivals needed.

For the limiting prime measures we use only continuous class functions invariant under simultaneous inversion. To see the requisite Haar convergence, apply the prime formula to $1+\tau$ and $1-\tau$ for each irreducible character $\tau$ of $P$, as in [the detector](E8-COMPACT-CUBIC-DETECTOR.md). Pullback stays irreducible by density. Subtraction gives the real-part integral, and the symmetrized measures then converge by character approximation. In particular we are not assuming an unproved *statistical independence* statement in addition to the cited prime formula.

## 2. Projection

Put $b(t)=\max(-248,\min(t,248))$ and let $P_x$ be the projection onto the sum of the cohomology summands with target exterior. Then
$$
                  \lim_{\sigma\downarrow1}\mathcal A_\sigma
                         \big(c_v\,b(T_v)\big)=P_x
$$
in operator norm on $B$. In particular the trace of the limit is a nonnegative **integer**, and it is positive if and only if the desired strict occurrence holds. It counts a cohomological dimension, not in general the pinned multiplicity.

On a matching summand $b(T_v)=c_v$ almost everywhere. The mean of $c_v^2$ tends to one by irreducibility and reality of the adjoint character $\chi$ of $U$. For a rival in the product case one must take care: the evaluated trace need not stay bounded.

On each component of $C$ write that trace as $\sum_k q_v^{k/2}\chi_k(r_v)$, where $\chi_k$ is the character on the Arthur weight-$k$ space. Opposite spaces have equal characters by the Arthur Weyl element. The invariant bilinear form on the adjoint space pairs them perfectly, so these characters are real and inversion-invariant on $C$. If all positive coefficients vanish identically on a component, the clipped trace there is $b(\chi_0)$. Otherwise let $k>0$ be the largest nonidentically vanishing weight on the component. Off the zero set of $\chi_k$ the clipped trace tends to $248\,\mathrm{sign}(\chi_k)$, uniformly where $|\chi_k|\ge\delta>0$. Conjugate and inverse components have the same rule. The omitted sets have arbitrarily small limiting upper measure as $\delta$ decreases to zero, by analyticity on each component and convergence of the symmetrized prime measures. Thus one may integrate the limiting bounded function of $C$ against $\chi$ on $U$. Product Haar measure gives zero since $\int_U\chi=0$. This proves the formula by the finiteness of the decomposition.

**Why the truncation?** Untreated Arthur weights can grow as powers of the residue size, so bounded equidistribution alone does not justify a correlation with the raw Hecke trace. For a second version use $b_0(t)=t/(1+t^2)$ and divide the limit by
$$
 \int_U \frac{\chi^2}{1+\chi^2}\,du\quad\in[1/(1+248^2),1].
$$
Indeed on the growing components this function tends to zero off the same null sets. This version uses the sum of the two resolvents $(T_v\pm iI)^{-1}$ divided by two. Both versions are finite-dimensional spectral operations, not an assertion that a fixed bounded-support local test implements them at every place.

## 3. An explicit near-match test

Suppose occurrence fails and $h$ is the number of distinct competing exteriors on $B$ (one may use $\dim B$ instead). For $0<\epsilon<1$, the upper Dirichlet density of
$$
     \{v:\mathrm{dist}(c_v,\mathrm{Spec}(T_v))\le\epsilon\}
$$
is at most $\min(1,118h\epsilon^{1/4})$. Set the distance to the empty spectrum to infinity. In particular even an error tending to zero on a positive-density set suffices if **the level and coefficient stay fixed**. No convergence rate for the prime averages is asserted.

To prove this, on a growing component the untruncated trace escapes every bounded interval off sets of arbitrarily small upper density. On another component it is a fixed character of $C$. By the product alternative and closed-set upper bounds it suffices to bound the Haar measure on $U$ of $|\chi-t|\le\epsilon$ uniformly in the real number $t$.

Use the Weyl integration formula. In the compact Cartan average additionally along the translate of one coroot circle $\alpha^\vee(z)$, $|z|=1$, which preserves torus Haar measure. On each translate the adjoint character has Laurent degree two, with top coefficient of modulus one: the only root attaining pairing two is $\alpha$. Multiplying $\chi-t$ by $z^2$ gives a quartic with unit-modulus leading coefficient. A point where its absolute value is at most $\epsilon$ lies within $\epsilon^{1/4}$ of one of its four complex roots. A disk of radius $r<1$ cuts an arc of normalized length at most $\arcsin(r)/\pi\le r/2$ on the unit circle. Thus the unweighted fraction is at most $2\epsilon^{1/4}$.

For the Weyl density, the alternating denominator on each translate has exponents between $-29$ and $29$, since the maximum of $\langle w\rho,\alpha^\vee\rangle$ is the highest-root height 29. By Cauchy–Schwarz and Parseval its squared supremum is at most 59 times its mean square. Integrate the resulting bound on each circle against the other torus variable and normalize by the total Weyl integral. This gives $2\cdot59=118$; summing over rivals proves the estimate.

**Checks.** The [root enumeration](RECIPROCITY-STATEMENT-TESTS.md) gives counts $1,56,126,56,1$ at pairings $-2,-1,0,1,2$ with one coroot. Half the absolute-pairing sum over positive roots is 29. The exponent $1/4$ is only a simple uniform bound, not claimed optimal. If $x$ is not full, a graph into a proper subgroup or a shared quotient can invalidate both the independence argument and the projection.

## 4. A precise target for the next proof attempt

Compute or bound from below the averaged trace of $c_v T_v(1+T_v^2)^{-1}$ on this **one compact quotient**, for example using a geometric calculation of resolvents with an error controlled after prime averaging. Any strictly positive lower limit suffices. A formula that already projects onto the target exterior, assumes a uniform bound for all untruncated spectra, or varies the space with $v$ does not answer the question. This is a concrete reformulation; no such lower bound is established here.