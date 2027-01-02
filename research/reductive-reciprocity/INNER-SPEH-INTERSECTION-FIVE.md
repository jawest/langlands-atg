# Five entries: the extra finite intersection disappears

**Conditional calculation for the signed Jacquet–Langlands tower at $t=-1$.** With four entries the two exceptional fields have [an extra intersection of degree nine](INNER-SPEH-INTERSECTION-NINE.md). Adding one entry changes which coordinates the two fields see. In particular, there is no monotonicity assertion for the finite defect.

Use the hypotheses and notation of the [rank calculation](INNER-SPEH-KERNEL-FIELDS.md) and [integral bound](INNER-SPEH-INTERSECTION-BOUND.md). For length five ($d=4$) the alternating direction is now $P_A$. Over the fixed field of the split sum, the retained coordinates are

| Field | Coordinates | Rank |
|---|---|---:|
| $K_A$ | $c,Z_1,Z_3,u_2,u_4$ | 9 |
| $K_S$ | $c,Z_1,Z_2,Z_3,Z_4,u_2,u_3$ | 15 |
| Common-coordinate field $K_0$ | $c,Z_1,Z_3,u_2$ | 8 |
| Generic field | all | 16 |

**Claim.** $K_AK_S=K_{\rm gen}$ and $K_A\cap K_S=K_0$, integrally. The first assertion follows from the disjoint omissions. For the second we need only (i) an upper bound on the *last* scalar coordinate on the common kernel and (ii) a supply of pure last-coordinate elements. We do not need a sharp denominator estimate for $u_3$.

## 1. The signed input

Use the parity variable of [THREE-BOUND](INNER-SPEH-THREE-BOUND.md), with both variables now multiplied by three. Put
$$
 a_h=X^h-Y^h,\qquad b_h=(X-Y)(X^{h-1}-Y^{h-1}).
$$
Work through degree four modulo $(X-Y)(X+Y)^2$. The trace-free coefficients of $F(3X)$ through degree three are $3p,3Q,3R$; its positive-degree scalar coefficients through degree four are multiples of nine by determinant one. Indeed, for $F=fI+B_0$ with $B_0$ trace-free, $f^2=1+\mathrm{tr}(B_0^2)/2$, so through degree four only the first three trace-free coefficients enter the scalar calculation. The same holds for determinant-one gauges and inverses. Here $Q=3K$ and $R=9F_3^0$ in the old variable. In the off-diagonal block write
$$
 cI+3a_1 z+3a_2 W+b_2 UI+3a_3 D+b_3 VI+3a_4 D_4+b_4 LI,
$$
so $U=9u_2$, $V=27u_3$, $L=81u_4$. We use the following inputs from [the signed third-degree comparison, §§1–2](INNER-SPEH-INTERSECTION-NINE.md), not its lattice conclusion:
* $p,Q,R,z,W,D,U$ are integral; $U\equiv c/2\bmod3$.
* In wild normalization at two, write $B=R-p$. Modulo three, $B_S=p_S+Q_S$ and $B_J=Q_J-p_J$. On each of these two dihedral axes the evaluations of $(p_i,Q_i)$ span the residual pair space over $\mathbf F_3$.
* The rational descent for $t=-1$ puts the image coordinates in the rational axes and the scalars in $\mathbf Q_3$.

There is no loss of precision in extracting scalar coordinates. With $D_{\rm pol}=X-Y$ and $S_{\rm pol}=X+Y$ the change of variables is integral at three. In the quotient, $b_2=D_{\rm pol}^2$, $b_3=D_{\rm pol}^2S_{\rm pol}$ and $b_4=D_{\rm pol}^4/4$.

Neither $D_4$ nor the fourth trace-free deformation coefficient needs to be integral.

## 2. A bound by interpolation of three twists

We claim that on the image of $N=\ker T$,
$$
                        c=U=0\quad\Longrightarrow\quad L\in9\mathbf Z_3. \tag{1}
$$
Start in the global gauge in which the primitives vanish at three. The multiplication law gives $d_9L\in9\mathcal O$ and $d_5U\in9\mathcal O$: a positive-degree scalar coefficient of the correcting matrices contributes nine, and a product of two trace-free terms contributes three twice. In degree four, $V$ times the degree-one matrix is trace-free. A fourth trace-free term against the constant scalar has trace zero too.

At two use wild normalization. Through degree three the scaled positive-degree gauge coefficients are divisible by three. All changes to $U,L$ are therefore divisible by nine: two positive-degree factors, or a determinant-prescribed scalar part, are necessary. This also holds for the fourth gauge term, whose trace-free part contributes nothing. In this gauge the local deformation is trivial: once trivial on wild inertia it centralizes the wild dihedral action, and determinant one forces the scalar series to be one. Thus at two the original differentials have primitives divisible by nine. These gauge comparisons use the simultaneous normalization of §2 of the signed comparison.

For clarity, $L$ itself is integral. At $5,17$ local duality kills integral $H^2$ in twist nine by nine, since $v_3(q^8-1)=1,2$ respectively. Apply this to $d_9L/9$ to get integral primitives of $d_9L$. At three use zero and at two the preceding comparison. As in the [scalar-pole argument](INNER-SPEH-SCALAR-POLE.md), if a positive power of three were minimally needed to clear $L$, the resulting residual cocycle would be locally trivial at all four primes. Indeed the local rational difference at $2,5,17$ is a coboundary and an integral coboundary there has an integral primitive by absence of residual invariants. Joint Kummer restriction is injective, and normalization at three kills any residual global coboundary. This contradicts minimality.

Modulo three, $L$ is now a twist-one cocycle, zero at three and locally trivial at two. Kummer theory as in the scalar-pole argument gives $\bar L=\ell\bar c$ as cochains. Lift $\ell$ to $\tilde\ell\in\mathcal O$ and take $\alpha=4\tilde\ell,\ \beta=-\tilde\ell$. Then
$$
                 \alpha/2+\beta=\tilde\ell,\qquad \alpha/2+2\beta=0 .
$$
The first equality makes $L-\alpha U-\beta c$ divisible by three. The second makes its twist-nine differential divisible by nine, since
$$
 \varepsilon^8-1\equiv2(\varepsilon^4-1)\pmod9,\qquad
 U\equiv c/2\pmod3.
$$
Set $J_*=L-\alpha U-\beta c$. Now $J_*/3$ reduces to a twist-one cocycle, zero at three. To check local triviality at two, work in wild normalization, which changes $J_*$ by a multiple of nine. Write
$$
 L=(\varepsilon^9-1)l,\quad U=(\varepsilon^5-1)u,\quad c=(\varepsilon-1)b.
$$
Here $L,U$ are rational local coboundaries by the vanishing in their twists, and $c$ is trivial locally at two by its Kummer description. Their primitives are integral by absence of residual invariants. For the same reason $l\equiv\tilde\ell b$ and $u\equiv b/2$ modulo three. Thus $j=l-\alpha u-\beta b$ is divisible by three, and
$$
 J_*-(\varepsilon-1)j=(\varepsilon^9-\varepsilon)l
           -\alpha(\varepsilon^5-\varepsilon)u\equiv0\pmod9
$$
since $2\tilde\ell-\alpha/2=0$. Dividing by three gives the required residual local coboundary. Applying the Kummer line again gives $L\equiv\alpha U+\beta'c\bmod9$ for a suitable $\beta'$. This persists in wild normalization and proves (1).

## 3. Two conjugations produce a pure top coordinate

Let $e$ denote wild averaging, $e_i$ an individual nontrivial dihedral character projector. These preserve the actual compact image since it is a closed additive group and their denominators divide eight. Take the scalar projection $v$ of an element with $c=1$ as in [the four-entry calculation, §3](INNER-SPEH-INTERSECTION-NINE.md). For $g,h\in G$ consider
$$
                               e\,g\,e_i\,h\,v.
$$
Here group elements act by conjugation. The middle projection kills all scalars and the last kills all trace-free entries. The constant is zero. After the first action and middle projection the first three trace-free readings, divided by three and reduced, are proportional to
$$
                     (p_i(h),Q_i(h),B_i(h)).
$$
Indeed $a_1b_2=4a_3$, so $U$ contributes $4pU\equiv-p$ at the third entry. No $V$ term can contribute through degree three.

For the second action use
$$
 a_1^2=b_2,\quad a_1a_2=b_3,\quad a_1a_3=b_4,\quad a_2^2=0.
$$
These identities hold in the indicated quotient. Taking half the trace gives $(U,V,L)$ divisible by nine on these elements. After dividing by nine and replacing the last coordinate by the last minus the first, reduction gives, up to a common unit,
$$
 \left(p_gp_h,\quad p_gQ_h+Q_gp_h,\quad p_gB_h+B_gp_h\right). \tag{2}
$$
Subscripts denote evaluation on the chosen axis. Before subtraction the last term was $p_gB_h+R_gp_h$. The common unit includes the norm of the axis and the residual characters: the seed preserves each axis residually and all the twists are odd. The fourth trace-free reading is killed by the final average.

Each common unit may depend on the two group elements and the axis; invert it separately on each row before taking the residual span. By bilinearity we may test (2) on the two basis vectors for each evaluation pair. On either axis the pair $(1,0),(0,1)$ gives $(0,1,1)$. With both inputs $(1,0)$ we get $(1,0,2)$ on $S$ and $(1,0,-2)$ on $J$. The determinant of these three rows is four, a unit at three. Thus the three vectors span. Lifting an invertible minor over $\mathbf Z_3$ shows that the closed span contains **all** triples in $9\mathbf Z_3^3$ with $c=0$ and no trace-free coordinates, in particular every pure $L$ of that size.

Now subtract the pure $L$ coordinate from any element of the common kernel using (1). What remains is supported on $Z_2,Z_4,u_3$, precisely the alternating omissions. The subtracted element is supported on the other omission. The sum of these omission subgroups is closed by compactness, so Galois correspondence applies. This proves the asserted integral intersection without assuming saturation of the image.

The argument is conditional arithmetic, not an end-to-end Lean verification. It does not extrapolate a parity law to longer lists.
