# Calibrate one reversing place with two line references

**Proposed extension, for review.** The [mixed cubic calculation](E8-MIXED-REAL-CANCELLATION.md) cancels a common real input. That works when the source has the same real parameter as a convenient reference. For a native position over a field with several real places, there is no reason to assume one such reference exists. Instead compare **two** line references over the rationals on one auxiliary polygon with just one infinite place. This gives a ratio at that place. A different reference on the actual polygon fixes the remaining global scale.

This note assumes XXII and the indicated parts of XXVI.A. The [earlier referee report](https://github.com/jawest/langlands-atg/blob/87fde0735e36676786602002a738b38d2c6f36f8/research/reductive-reciprocity/E8-MIXED-CUBIC-INDEPENDENT-REVIEW.md) covers support for a particular cubic, not these numerical comparisons.

## 1. Target and the finite hypotheses

Let $L/F$ be dihedral of order $2p$, $p$ an odd prime, and $K_i$ the reflection fields. Let $q$ be a full bounded ordinary split $E_8$ position over $F$ with positive pinned count. Assume integral angular parameters at the real places becoming complex, in the sense of [the switch note](E8-REAL-SWITCH-TEST.md). For the first reading assume **zero finite monodromy**; no restriction on inertia is intended. There is no assumed totally real ancestor. Write
$$
 f=m_F(q),\qquad h=m_{K_i}(q|_{K_i}),\qquad M=m_L(q|_L).
$$
The proposed inequalities are $f\le h\le M$ and $p h^2\le M(h+(p-1)f)$, with the additional [rank test](E8-BLOCK-AND-RANK-TESTS.md#2-positivity-is-not-the-only-gram-test).

The only finite input used below is equality of normalized local responses on **each labelled comparison**. At a split slot this is [the split calculation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39400-L39424). At the other finite slots, use the [zero-monodromy result](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39381-L39398) on a totally real local realization with the same marked action. Beyond this first reading:

* [Discrete phase](E8-DISCRETE-PHASE.md) would allow discrete nonzero Deligne maps, checked both downstairs and over each repeated ground.
* [In-family specialization](E8-PHASE-THROUGH-PACKET-JUMPS.md) would remove the finite condition. Neither extension is needed for the two rational references in §3.

## 2. A quotient with the measures left in

Fix an ordered pair $i,j$. Write $B=F$ for different reflections, $B=K_i$ for equal ones. The latter comparison is binary. Fix a cut taken up from $F$ and include all exceptions. Use one pin-one open vertex test per slot in a usable sector for each index. In the identity below $y$ denotes a ground position with unique class and trivial symmetry at the relevant exteriors, and $m_B(y)>0$. Denote by $I(y)$ the selected two-period contraction on regular representatives of the two smoothed Whittaker tests, and put
$$
 D_T(y)=r_T(y)A_T^\Sigma(y),\qquad
 H(y)=\frac{D_{K_i}(y)D_{K_j}(y)}{D_L(y)} I(y).
$$
In the binary case both subscripts $K_i,K_j$ mean the ground $B$. For each place of $B$ put
$$
 C_v(y)= R_v(y)
 \frac{A_{L,v}(y)}{A_{K_i,v}(y)A_{K_j,v}(y)}
 \frac{r_{K_i,v}(y)r_{K_j,v}(y)}{r_{B,v}(y)r_{L,v}(y)}.
$$
$R_v$ is evaluated on the chosen regular representative at the identity marking, with the independent central factor taken out as in [the central calculation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39240-L39260). This notation **does not** assume the response is independent of the chosen test. The products in each subscript run over the places above $v$.

For two such positions $y,b$ on the **same** polygon, with $b$ a unit-count reference on all levels, the comparison to check is
$$
 \frac{H(y)}{H(b)}
   =\frac{m_B(y)}{m_B(b)}
                   \prod_{v\in\Sigma_B}\frac{C_v(y)}{C_v(b)}. \tag{1}
$$
This is [the quotient calculation](E8-MIXED-REAL-CANCELLATION.md#3-the-quotient-calculation) before cancelling the infinite factors. More explicitly:

1. Use [XXII, two-period identity](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130846-L130880) with [the merged orbit](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130769-L130789). Only marking 1 and one ground type survive. The central character on the extra split torus is $\eta\circ\rho$, not a freely varying input. Its geometric prescription is trivial. The auxiliary quotient is trivial. The [cut square](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L134651-L134704) and [Whittaker weight](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L112550-L112589) leave $m_B(y)/(r_B(y)A_B(y))$ times the independent central weight. The quotient of the twisted and ordinary completed adjoints is $A_L/(A_{K_i}A_{K_j})$ by circle homology, also for the two parallel edges. Multiplying by the displayed $D$'s leaves the local factors in (1). [Restoration](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130917-L130948) uses only values.
2. The two sources may have **different usable sectors**. The density $J$, the cut volume of the auxiliary torus and the central denominator depend only on the common resolution and measures, not the inner vertex forms. In XXII the sector enters the right side through the matched input, hence is retained in $R_v$. On the left use the actual [cut periods](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L134484-L134512), not volume-one periods. The [two chart translations](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123555-L123604) preserve the prescribed measures. Thus one must not introduce a ratio of volumes of inner forms. The globalizing condition is checked for each choice by [real localization](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39434-L39445).
3. For a reference with one pinned copy on every level, $H(b)=1$ by the [mixed formula](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L134730-L134760): the upper Whittaker norm squared is $1/D_L$ and the two pairings are $1/D_{K_i}$ and $1/D_{K_j}$. The norm-slice factor is one for the semisimple groups. These assertions use the normalized local Whittaker **squares** there, not the pin only up to a scalar. Regular access prescribes the contraction on the pinned member and zero on the other members using whole invariant-form spaces. In particular every denominator response is nonzero.

Equation (1) does not transport a global measure between two number fields. Its use is always internal to one polygon.

## 3. The single reversing slot

Choose the comparison point at infinity to be the regular principal angular parameter $z_0$ with inversion switch. For any permitted real parameter $z$, take a rational toral line reference $b_z$ by [the switch construction](E8-REAL-SWITCH-TEST.md), and $b_0$ for $z_0$. Avoid **both** finite fields required by toral copy. Choose one [rational reversing polygon](E8-NATIVE-MIXED-SUPPORT.md#1-a-reversing-rational-polygon-disjoint-from-any-finite-field) disjoint from their compositum. For a repeated pair choose instead one imaginary quadratic disjoint from the same compositum. In each case both references have the required line property on every field used. They are Weil positions and thus have zero Deligne action even at bad finite places.

Use (1) with $y=b_z$, $b=b_0$. Both $H$'s and both ground counts are one. Every finite ratio is one by the finite comparison, so
$$
                    C_{\mathbf R}(b_z)=C_{\mathbf R}(b_0).
$$
There is only **one** infinite place downstairs. This is an equality of complex values. It does not follow by comparing absolute values. We did not assume a normalization theorem for an odd polygon with a reversing real place.

To apply it to a particular target test, put its local inputs on the rational comparison from the start. All reflections are conjugate; identify the free left edge sets by left translation respecting the two right adjacencies. Transport the whole block, including its charts, sectors, normalized Whittaker squares and trace character. At a real ground completion the trace character has the same normalization. Prescribe the relative matrices on the union of the local packet lists for this parameter, using [regular access](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130094-L130114). Use the same regular representative when transporting back. Alternatively keep the phased geometric output and central average fixed by [fibre invariance](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130722-L130762). The argument works for every usable choice, since a line comparison with unit pins has $H=1$ for every such choice. In particular the reference and target need not use the same sector as **each other**. Each local test travels with **its own** sector.

One check on conventions: for the two [nonconjugate switches with identical complex restriction](E8-REAL-SWITCH-TEST.md#3-same-complex-parameter-different-real-answers), $U_v=A_{L,v}/(A_{K_i,v}A_{K_j,v})$ is $\pi^{-24}$ versus $\pi^8$. Thus the unnormalized unit-pin responses must differ by the inverse ratio, namely $R_v(s_4)/R_v(s_8)=\pi^{32}$. Equating the two unnormalized values would falsify the calculation.

## 4. The actual polygon

Choose a rational principal angular line reference whose degree-30 cyclic Weyl field avoids the normal closure of the actual $L$ over the rationals, as in [the simultaneous reference construction](E8-JOINT-INFINITY.md). Use its restriction $b$ over $F$. The full Weyl image survives at every level. It has parameter $z_0$ at every real place of $F$. It need not match any of the complex places.

Apply (1) to the actual pair. Every reversing real ratio is one by §3, independently of the other real labels; every split infinite ratio is one by the local split calculation. Separately matched tensors are [jointly admissible](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L125114-L125147), and the original product is recovered **after** restoring the selectors. All finite ratios are one under the selected finite hypothesis. It follows that $H(q)=f$ for a distinct pair. This already excludes a zero vertex count by the [empty-repeat argument](E8-FIXED-CUT-VANISHING.md).

For a repeated pair use (1) afresh on $L/K_i$ with the now positive ground count $h$. Every real place of $K_i$ becoming complex comes from the unique fixed vertex at a reversing real place of $F$, with the unchanged real map. Thus §3 is applicable on its **binary** polygon, not by identifying binary and odd phases. We get $H(q|_{K_i})=h$.

Use the same uncontracted vertex tests, edge Whittaker functional and cut measures for each index across all these comparisons. Only the regular representatives of their pairings vary. Rescaling yields the common Gram entries $M,h,f$ of [the numerical test](E8-DISCRETE-PHASE.md#3-simultaneous-numerical-constraint). This gives the stated inequalities.

**A falsification experiment before any packet limits.** Over $F=\mathbf Q(\sqrt2)$ take the normal closure of $X^3-2$ over $F$. Give the two real places the distinct local switch data in §3. Test the two scalar ratios on separate rational comparisons, not by assuming those labels occur together globally. Use the same compactly supported regular representatives on each matched real packet list. If a real comparison produces a factor of modulus one in place of the required $\pi^{32}$ ratio of raw responses, the numerical extension is wrong or the normalizations have not been matched. This is an analytic target for a referee, not a reported evaluation of a real orbital integral.

**Stop if:** the sector or choice of pin changes a factor outside the local responses in (1); the regular representative cannot be used for the same whole local matrices on the auxiliary polygon; or the common normalized vectors fail to agree on regrouping. These are distinct failure modes. The weaker nonvanishing route requires no numerical equality of phases.