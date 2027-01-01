# Mixed cubic: cancel the real period instead of computing it

**Conditional numerical result, revised after review.** Consider split $E_8$, a full bounded ordinary position $q$ over $\mathbf Q$ with regular root-integral exponents, and
$$
 K=\mathbf Q(\sqrt[3]{2}),\quad L=K(\zeta_3),\quad
                h=m_K,\qquad M=m_L .
$$
Use the equipped tower and the December papers as hypotheses. The [independent report](https://github.com/jawest/langlands-atg/blob/87fde0735e36676786602002a738b38d2c6f36f8/research/reductive-reciprocity/E8-MIXED-CUBIC-INDEPENDENT-REVIEW.md) accepts **support** in this example. The subsequent [numerical report](E8-MIXED-NUMERICAL-REFEREE.md) accepts the following deduction with the finite test repair incorporated below. This is not an independent verification of the manuscripts or a Lean proof.
$$
                   1\le h\le M,\qquad 3h^2\le M(h+2).
$$
The main gain is that no local phase theorem at a reversing real place is necessary. First try the proof with **zero finite monodromy**. The all-monodromy variant in §4 uses totally real twins, not density in a varying packet.

## 1. Compare two sources on the very same mixed polygon

Write $i,j$ for two different reflections and $K_i,K_j$ for their fixed fields. Let $b$ be a rational toral reference with the **same whole real map** as $q$, using a degree-30 cyclic CM Weyl field disjoint from $L$. See [the real reference](E8-REAL-SLOT-REFERENCE.md) and [toral copy](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10985-L11006). We may choose the auxiliary cyclotomic prime after specifying a further finite avoidance field. The reference is a Weil position, hence has zero Deligne action at every finite place. All four reference counts are one. The ground count for $q$ is also one by [Proposition 33.4](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38909-L38923).

Take a common ground cut including all exceptions of both calculations. Fix the trace character, chart gauges, measures and spherical vectors as in [XXII](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123555-L123604). For each reflection choose **one** usable sector and open test at infinity with lower pin one. Use the identical local data for $b$ and $q$, since the restricted real and complex maps agree. At finite places choose unit-pin open tests separately for each source. Keep each index's choices fixed as its partner varies. Finite sectors are neutral. For the two colors local sectors globalize independently, and the induced edge torsors are trivial. The same charts can be used in both comparisons.

For $x=q,b$ put $D_T(x)=r_T(x)A_T^\Sigma(x)$ with the [cut notation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39143-L39162). In the pinned edge multiplicity space let $w_0$ represent the Whittaker functional and $u_i$ be the smoothed vertex vector obtained by contracting against the local Whittaker lines. Use cut measures, **not probability periods**. By [XXII, cut square and mixed identity](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L134651-L134760),
$$
 w_0^*w_0=m_L(x)/D_L(x),\qquad
 w_0^*u_i=m_{K_i}(x)/D_{K_i}(x).
$$
The positive split axes in the mixed formula for bare $E_8$ have dimension zero, so the norm-slice factor is one. There is at most one strict descent by alignment on $L$ and its trivial centralizer. For the full position this includes the case of an absent vertex: the strict sum is then empty. The [individual and primitive formulas](https://github.com/jawest/langlands-atg/blob/87fde0735e36676786602002a738b38d2c6f36f8/research/reductive-reciprocity/E8-MIXED-CUBIC-INDEPENDENT-REVIEW.md#2-uniqueness-whittaker-mass-and-the-missing-cusp-shortcut) supply the correct whole tuples and masses.

On the reference line alone, these equalities already give
$$
   u_i(b)^*u_j(b)=D_L(b)/(D_{K_i}(b)D_{K_j}(b)).
$$
In particular the reference cross value is nonzero for these very choices.

## 2. Which test must be identical at infinity?

On the local upper packet prescribe the smoothing contraction of the two chosen tests on the pinned representation and zero on the others, **as matrices on the whole invariant-form spaces**. Use [XXII, regular access](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130094-L130114). At infinity prescribe the union of the two finite local packet lists and use one common regular representative. The requirements agree on overlaps: the local upper representation and Whittaker pairing are the same. A phase of a local Whittaker functional cancels in its square. Over the three complex edge coordinates take the very same tensor of local pairings for every pair; only the two vertex groupings vary. Use the same upper Hilbert norm on regrouping by restriction of scalars. Selection cannot introduce a second packet on either exterior by uniqueness. The local relative matrices therefore give $u_i(x)^*u_j(x)$ after the global period expansions. No identification between the two global spaces is intended.

**At a finite place impose more than those matrices.** Choose the regular representative of the class of $f_i^*P_{\rm Wh}f_j$ in the upper infinitesimal fibre of the two-sided vertex coinvariants, with the [level averaging](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39263-L39270) for the normalized local Whittaker pairing. Equalities on irreducibles alone can miss nilpotent directions in a fibre. Use the second assertion of [XXII, Lemma 245.4](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130094-L130112) on the finitely many relevant Bernstein components: [finiteness over the infinitesimal centre](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39306-L39323) gives the finite-codimension ideal required there. Prescribe any other distinct fibres simultaneously by Chinese remaindering, as in [the local construction](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39760-L39778). The packet matrices factor through the chosen quotient; this direction of implication is the one needed. For the exceptional transport in §4 keep the same regular test on both polygons.

Use the same regular orbital input at infinity, not just tests having the same eigenvalue. The one surviving marking is 1. Take [the same auxiliary resolution](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123884-L123894) with $P=H=E_8\times C$, $Q_{\rm aux}=1$, geometric character 1 and [spectral character](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L125300-L125311) $\eta\circ\rho$ on $C$. The oriented local response at infinity has **the same value** in both calculations: identical input, sector, Cartan phase, whole parameter and central prescription. Match to the larger required order, or use [fibre invariance](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130722-L130762) at motion one. Global selectors are allowed to differ; [restoration](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130917-L130948) returns the original values before division. The nonzero reference cross value proves the common real factor is nonzero.

This avoids a trap: identical complex restrictions alone would not do. [Two switches](E8-REAL-SWITCH-TEST.md) with the same complex restriction give different real Euler factors.

## 3. The quotient calculation

Write $I_x=u_i(x)^*u_j(x)$ and $U(x)=A_L(x)/(A_{K_i}(x)A_{K_j}(x))$, with complete adjoint factors but no conductor powers. Use **XXII** [merged orbit](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130769-L130789) and [two-period comparison](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130846-L130880), not the odd split-infinity proposition. By [identity selection](https://github.com/jawest/langlands-atg/blob/87fde0735e36676786602002a738b38d2c6f36f8/research/reductive-reciprocity/E8-MIXED-CUBIC-INDEPENDENT-REVIEW.md#3-one-term-calculation-from-xxii-2467), only one ground type survives, with its Whittaker copies already summed. The grid has degree zero after the trivial-centralizer reduction; no derivative appears. For $[a]=a(q)/a(b)$ we obtain
$$
 \frac{I_q}{I_b}
  = \frac{[U]}{[r_{\mathbf Q}]}\,
       \prod_{v\in\Sigma,\ v<\infty}
                          \frac{R_v(q)}{R_v(b)}.                 \tag{1}
$$

Here are the cancellations, separately:

* The slice density $J$, the central cut volume, outer divisor, auxiliary quotient volume and central partial denominator are fixed by the polygon and resolution, not by $x$. The quotient is trivial. The two ground masses are one.
* [XXII, definition of $W$](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L112550-L112589) together with the cut square gives $W_x=1/(r_{\mathbf Q}(x)A_{\mathbf Q}(x))$ times the common independent split-torus weight. The twisted completed factor contributes the twisted adjoint times the same central factor for both. The virtual edge module minus the two vertex modules is $\eta-1$, also across a reversing real place, by the cellular chain complex of the circle. Thus Artin induction gives the displayed $U$. This is a representation-ring calculation, not an application of a split-infinity period theorem.
* At finite places $R_v$ is the response on the regular product representative with the independent torus removed. Removing it multiplies numerator and denominator by the same fixed local factor, as seen in the [central calculation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39240-L39260). At infinity everything local has already cancelled by §2.

When $q$ has zero finite monodromy, the [local finite normalization](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39381-L39398) gives for both sources
$$
 R_v(x)\,U_v(x)\,
 \frac{r_{K_i,v}(x)r_{K_j,v}(x)}
 {r_{\mathbf Q,v}(x)r_{L,v}(x)}=C_v^0 .
$$
Here $U_v$ is the quotient of the local factors on the same sheets as $U$. This is the local computation for the **labelled** polygon: it can be made entirely on a totally real realization of that finite action. It does not assert a product formula on a mixed polygon. The baseline is nonzero. The same displayed equality of *ratios* suffices even if an overall common convention changes both local values. At infinity $[U_\infty]=1$ and $r_\infty=1$. Inserting the finite ratios in (1), using $r_v=1$ outside the cut, gives
$$
 \frac{I_q}{I_b}
      =\left[\frac{D_L}{D_{K_i}D_{K_j}}\right].
$$
This division used only a line **for the reference**. In particular it did not assume that $M=1$.

## 4. Nonzero finite Deligne groups: compare the exceptional product on a twin

Let $S_N$ be the finite set of nonzero Deligne places for $q$. Choose a [totally real rational twin](E8-CUBIC-TWIN.md) matching the labelled local cubic actions at every prime of $S_N$, including the wild case at 3 when needed. Choose the Weyl field for $b$ disjoint from both closures by taking a new cyclotomic prime unramified in their compositum. All four counts on the twin are one for both sources. For $q$ this uses the totally real theorem; for $b$ it uses toral copy. Use [the single-line calculation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39426-L39470) there. The products of the normalized local constants for the two computations are both one. Off $S_N$ their ratios are already one by split or zero-monodromy normalization. Therefore the product of the ratios **over $S_N$** is one as well.

At each of those primes transport the tests and regular matrices for each source separately to the twin (or choose them there first). The marked local ground fields, ordered colors, trace characters, sheet maps and Deligne actions agree. An inner relabelling of the decomposition action is implemented by left translation of edge indices. Identity-marking fibre invariance identifies the regular values, and the central factors cancel in each ratio. This recovers exactly the missing finite product in (1); it does not require a local density theorem at a packet jump. The twin does not need to match any new finite ramification of $b$ where $q$ has zero monodromy.

## 5. Getting the diagonal without a mixed odd-polygon formula

For the repeat take the ground to be $K_i$, the upper field $L$, and **the same two sources** $q,b$ restricted to $K_i$. If $h=0$ the repeated selection is empty. Otherwise repeat §3 with $K_j=K_i$ and ground mass ratio $h/1$ rather than $1/1$. Thus the right side of (1) now carries the factor $h$ and uses $r_{K_i}$ in place of $r_{\mathbf Q}$. The real blocks agree between the two sources within this binary calculation. For nonzero monodromy repeat §4 on the binary extension of the cubic twin, matching all places above the exceptional primes. The reference value on the original binary comparison is $D_L(b)/D_{K_i}(b)^2$. Consequently the target value is $hD_L(q)/D_{K_i}(q)^2$, including zero in the empty case. This uses no equality between binary and hexagon phases. See [the numerical report, §§4–6](E8-MIXED-NUMERICAL-REFEREE.md#4-quotient-computation).

Thus put $w=\sqrt{D_L}w_0$ and $v_i=D_{K_i}u_i/\sqrt{D_L}$ for the target. With the same transported vertex chart and open test for each index on every use we get
$$
  \|w\|^2=M,\quad w^*v_i=\|v_i\|^2=h,\quad v_i^*v_j=1\ (i\ne j).
$$
The diagonal statement uses the same global period with the places regrouped, not an independent realization of an abstract matrix. Apply Cauchy to $w$ and $\sum_i v_i$. This gives $3h^2\le M(h+2)$; the order inequalities follow from pairwise differences.

**Small-count falsifier.** With the separate [quadratic trace parity](E8-DIHEDRAL-THRESHOLD.md) $M\equiv h\bmod2$, the following is a list of necessary possibilities from just these tests, not claimed examples:

| $M$ | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|
| $h$ | 1 | none | 1 | 2 | 1 | 2 | 1 or 3 |

In particular $M=5,h=3$ passes every two-column test but gives $27>25$ on the full sum. This excludes a formal pattern, not a known automorphic example. No general upper bound for $M$ is asserted.